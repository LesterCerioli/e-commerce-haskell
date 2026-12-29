{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Account
  ( getaccount
  , accountEndpoints
  , accountEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getaccountEndpoint :: StripeEndpoint
getaccountEndpoint = StripeEndpoint
  { endpointResource = "account"
  , endpointName = "GetAccount"
  , endpointMethod = "GET"
  , endpointPath = "/v1/account"
  , endpointTable = "stripe_get_account"
  }

-- | Retrieve account
getaccount :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccount env call = runStripeRequest env getaccountEndpoint call

accountEndpoints :: [StripeEndpoint]
accountEndpoints =
  [ getaccountEndpoint
  ]

accountEndpointMap :: [(Text, StripeEndpoint)]
accountEndpointMap =
  [ ("GetAccount", getaccountEndpoint)
  ]
