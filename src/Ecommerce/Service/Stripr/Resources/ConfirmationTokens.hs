{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.ConfirmationTokens
  ( getconfirmationtokensconfirmationtoken
  , confirmationTokensEndpoints
  , confirmationTokensEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getconfirmationtokensconfirmationtokenEndpoint :: StripeEndpoint
getconfirmationtokensconfirmationtokenEndpoint = StripeEndpoint
  { endpointResource = "confirmation_tokens"
  , endpointName = "GetConfirmationTokensConfirmationToken"
  , endpointMethod = "GET"
  , endpointPath = "/v1/confirmation_tokens/{confirmation_token}"
  , endpointTable = "stripe_get_confirmation_tokens_confirmation_token"
  }

-- | Retrieve a ConfirmationToken
getconfirmationtokensconfirmationtoken :: AppEnv -> StripeCall -> IO (Either Text Value)
getconfirmationtokensconfirmationtoken env call = runStripeRequest env getconfirmationtokensconfirmationtokenEndpoint call

confirmationTokensEndpoints :: [StripeEndpoint]
confirmationTokensEndpoints =
  [ getconfirmationtokensconfirmationtokenEndpoint
  ]

confirmationTokensEndpointMap :: [(Text, StripeEndpoint)]
confirmationTokensEndpointMap =
  [ ("GetConfirmationTokensConfirmationToken", getconfirmationtokensconfirmationtokenEndpoint)
  ]
