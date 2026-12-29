{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.SetupAttempts
  ( getsetupattempts
  , setupAttemptsEndpoints
  , setupAttemptsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getsetupattemptsEndpoint :: StripeEndpoint
getsetupattemptsEndpoint = StripeEndpoint
  { endpointResource = "setup_attempts"
  , endpointName = "GetSetupAttempts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/setup_attempts"
  , endpointTable = "stripe_get_setup_attempts"
  }

-- | List all SetupAttempts
getsetupattempts :: AppEnv -> StripeCall -> IO (Either Text Value)
getsetupattempts env call = runStripeRequest env getsetupattemptsEndpoint call

setupAttemptsEndpoints :: [StripeEndpoint]
setupAttemptsEndpoints =
  [ getsetupattemptsEndpoint
  ]

setupAttemptsEndpointMap :: [(Text, StripeEndpoint)]
setupAttemptsEndpointMap =
  [ ("GetSetupAttempts", getsetupattemptsEndpoint)
  ]
