{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Client
  ( runStripeRequest
  , runStripeRequestWithConfig
  , loadStripeConfigFromEnv
  , mkStripeCall
  , mkStripeCallWithBody
  , mkEmptyCall
  ) where

import Control.Exception (SomeException, try)
import Data.Aeson (Value(..), eitherDecode, encode, object, (.=))
import qualified Data.Aeson.Key as Key
import qualified Data.Aeson.KeyMap as KM
import qualified Data.ByteString.Lazy as BL
import Data.List (foldl')
import Data.Maybe (fromMaybe)
import Data.Text (Text)
import qualified Data.Text as T
import qualified Data.Text.Encoding as TE
import Network.HTTP.Client
import Network.HTTP.Client.TLS (tlsManagerSettings)
import qualified Network.HTTP.Types as HTTP
import Network.HTTP.Types.URI (renderSimpleQuery)
import System.Environment (lookupEnv)
import Database.PostgreSQL.Simple (execute)
import Database.PostgreSQL.Simple.Types (Query(..))

import Ecommerce.DB.Connection (AppEnv, withConn)
import Ecommerce.Service.Stripr.Types

loadStripeConfigFromEnv :: IO StripeConfig
loadStripeConfigFromEnv = do
  key <- fromMaybe "" <$> lookupEnv "STRIPE_API_KEY"
  base <- fromMaybe "https://api.stripe.com" <$> lookupEnv "STRIPE_API_BASE_URL"
  ver <- fromMaybe "2026-12-16.endive" <$> lookupEnv "STRIPE_API_VERSION"
  pure StripeConfig
    { stripeApiKey = T.pack key
    , stripeBaseUrl = T.pack base
    , stripeApiVersion = T.pack ver
    }

mkEmptyCall :: StripeCall
mkEmptyCall = StripeCall [] [] []

mkStripeCall :: [(Text, Text)] -> [(Text, Text)] -> StripeCall
mkStripeCall pathParams queryParams = StripeCall pathParams queryParams []

mkStripeCallWithBody :: [(Text, Text)] -> [(Text, Text)] -> [(Text, Text)] -> StripeCall
mkStripeCallWithBody = StripeCall

renderPath :: Text -> [(Text, Text)] -> Text
renderPath = foldl' replaceOne
  where
    replaceOne p (k, v) = T.replace ("{" <> k <> "}") v p

buildUrl :: StripeConfig -> Text -> [(Text, Text)] -> [(Text, Text)] -> String
buildUrl cfg path pathParams queryParams =
  let rendered = renderPath path pathParams
      base = T.unpack (T.dropWhileEnd (== '/') (stripeBaseUrl cfg)) <> T.unpack rendered
      qs = if null queryParams
             then ""
             else T.unpack (TE.decodeUtf8 (renderSimpleQuery True [(TE.encodeUtf8 k, TE.encodeUtf8 v) | (k, v) <- queryParams]))
  in base <> qs

extractStripeId :: Value -> Maybe Text
extractStripeId (Object o) = case KM.lookup (Key.fromText "id") o of
  Just (String s) -> Just s
  _ -> Nothing
extractStripeId _ = Nothing

jsonToTextPairs :: [(Text, Text)] -> Value
jsonToTextPairs xs = object [Key.fromText k .= v | (k, v) <- xs]

insertResponse :: AppEnv -> StripeEndpoint -> StripeCall -> Int -> Value -> Maybe Text -> IO ()
insertResponse env endpoint call st body mErr = withConn env $ \conn -> do
  let reqParamsJson = BL.toStrict (encode (jsonToTextPairs (callPathParams call ++ callQueryParams call)))
      reqBodyJson = BL.toStrict (encode (jsonToTextPairs (callBody call)))
      respJson = BL.toStrict (encode body)
      sid = extractStripeId body
      q1 = "INSERT INTO stripe_api_calls (resource, endpoint_name, http_method, stripe_path, request_params, request_body, response_status, response_body, stripe_object_id, error_message) VALUES (?, ?, ?, ?, ?::jsonb, ?::jsonb, ?, ?::jsonb, ?, ?)"
  _ <- execute conn q1
    ( endpointResource endpoint
    , endpointName endpoint
    , endpointMethod endpoint
    , endpointPath endpoint
    , reqParamsJson
    , reqBodyJson
    , st
    , respJson
    , sid
    , mErr
    )
  let q2 = Query ("INSERT INTO " <> TE.encodeUtf8 (endpointTable endpoint) <> " (stripe_object_id, request_params, request_body, response_status, response_body, error_message) VALUES (?, ?::jsonb, ?::jsonb, ?, ?::jsonb, ?)")
  _ <- execute conn q2
    ( sid
    , reqParamsJson
    , reqBodyJson
    , st
    , respJson
    , mErr
    )
  pure ()

runStripeRequest :: AppEnv -> StripeEndpoint -> StripeCall -> IO (Either Text Value)
runStripeRequest env endpoint call = do
  cfg <- loadStripeConfigFromEnv
  runStripeRequestWithConfig env cfg endpoint call

runStripeRequestWithConfig :: AppEnv -> StripeConfig -> StripeEndpoint -> StripeCall -> IO (Either Text Value)
runStripeRequestWithConfig env cfg endpoint call = do
  result <- try doRequest :: IO (Either SomeException (Int, Value))
  case result of
    Left ex -> do
      let msg = T.pack (show ex)
      _ <- (try (insertResponse env endpoint call 0 (object ["error" .= msg]) (Just msg)) :: IO (Either SomeException ()))
      pure (Left msg)
    Right (st, val) -> do
      let mErr = if st >= 400 then Just ("HTTP " <> T.pack (show st)) else Nothing
      _ <- (try (insertResponse env endpoint call st val mErr) :: IO (Either SomeException ()))
      if st >= 400
        then pure (Left ("Stripe API error HTTP " <> T.pack (show st)))
        else pure (Right val)
  where
    doRequest :: IO (Int, Value)
    doRequest = do
      manager <- newManager tlsManagerSettings
      let url = buildUrl cfg (endpointPath endpoint) (callPathParams call) (callQueryParams call)
      initReq <- parseRequest url
      let methodBs = TE.encodeUtf8 (endpointMethod endpoint)
          hasBody = not (null (callBody call)) && endpointMethod endpoint /= "GET"
          bodyBs = renderSimpleQuery False [(TE.encodeUtf8 k, TE.encodeUtf8 v) | (k, v) <- callBody call]
          req = initReq
            { method = methodBs
            , requestHeaders =
                [ ("Authorization", "Bearer " <> TE.encodeUtf8 (stripeApiKey cfg))
                , ("Stripe-Version", TE.encodeUtf8 (stripeApiVersion cfg))
                , ("Content-Type", "application/x-www-form-urlencoded")
                , ("Accept", "application/json")
                ]
            , requestBody = if hasBody then RequestBodyBS bodyBs else RequestBodyBS ""
            }
      resp <- httpLbs req manager
      let st = HTTP.statusCode (responseStatus resp)
          raw = responseBody resp
          val = case eitherDecode raw of
            Right v -> v
            Left _ -> object ["raw" .= TE.decodeUtf8 (BL.toStrict raw)]
      pure (st, val)
