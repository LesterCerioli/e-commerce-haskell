{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Tokens
  ( posttokens
  , gettokenstoken
  , tokensEndpoints
  , tokensEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

posttokensEndpoint :: StripeEndpoint
posttokensEndpoint = StripeEndpoint
  { endpointResource = "tokens"
  , endpointName = "PostTokens"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tokens"
  , endpointTable = "stripe_post_tokens"
  }

-- | Create a bank account token
posttokens :: AppEnv -> StripeCall -> IO (Either Text Value)
posttokens env call = runStripeRequest env posttokensEndpoint call

gettokenstokenEndpoint :: StripeEndpoint
gettokenstokenEndpoint = StripeEndpoint
  { endpointResource = "tokens"
  , endpointName = "GetTokensToken"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tokens/{token}"
  , endpointTable = "stripe_get_tokens_token"
  }

-- | Retrieve a token
gettokenstoken :: AppEnv -> StripeCall -> IO (Either Text Value)
gettokenstoken env call = runStripeRequest env gettokenstokenEndpoint call

tokensEndpoints :: [StripeEndpoint]
tokensEndpoints =
  [ posttokensEndpoint
  , gettokenstokenEndpoint
  ]

tokensEndpointMap :: [(Text, StripeEndpoint)]
tokensEndpointMap =
  [ ("PostTokens", posttokensEndpoint)
  , ("GetTokensToken", gettokenstokenEndpoint)
  ]
