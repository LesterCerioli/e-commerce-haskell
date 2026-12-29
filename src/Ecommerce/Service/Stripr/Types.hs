{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Types
  ( StripeConfig(..)
  , StripeCall(..)
  , StripeStoredResponse(..)
  , StripeEndpoint(..)
  , defaultStripeConfig
  ) where

import Data.Aeson (FromJSON, ToJSON, Value)
import Data.Text (Text)
import Data.Time (UTCTime)
import Database.PostgreSQL.Simple (FromRow)
import GHC.Generics (Generic)

data StripeConfig = StripeConfig
  { stripeApiKey :: Text
  , stripeBaseUrl :: Text
  , stripeApiVersion :: Text
  } deriving (Show, Eq)

defaultStripeConfig :: Text -> StripeConfig
defaultStripeConfig key = StripeConfig
  { stripeApiKey = key
  , stripeBaseUrl = "https://api.stripe.com"
  , stripeApiVersion = "2026-12-16.endive"
  }

data StripeEndpoint = StripeEndpoint
  { endpointResource :: Text
  , endpointName :: Text
  , endpointMethod :: Text
  , endpointPath :: Text
  , endpointTable :: Text
  } deriving (Show, Eq, Generic)

instance ToJSON StripeEndpoint
instance FromJSON StripeEndpoint

data StripeCall = StripeCall
  { callPathParams :: [(Text, Text)]
  , callQueryParams :: [(Text, Text)]
  , callBody :: [(Text, Text)]
  } deriving (Show, Eq, Generic)

instance ToJSON StripeCall
instance FromJSON StripeCall

data StripeStoredResponse = StripeStoredResponse
  { storedId :: Int
  , storedStripeObjectId :: Maybe Text
  , storedRequestParams :: Maybe Value
  , storedRequestBody :: Maybe Value
  , storedResponseStatus :: Maybe Int
  , storedResponseBody :: Value
  , storedErrorMessage :: Maybe Text
  , storedCreatedAt :: Maybe UTCTime
  } deriving (Show, Eq, Generic)

instance ToJSON StripeStoredResponse
instance FromJSON StripeStoredResponse
instance FromRow StripeStoredResponse
