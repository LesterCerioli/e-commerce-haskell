{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.ExternalAccounts
  ( postexternalaccountsid
  , externalAccountsEndpoints
  , externalAccountsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

postexternalaccountsidEndpoint :: StripeEndpoint
postexternalaccountsidEndpoint = StripeEndpoint
  { endpointResource = "external_accounts"
  , endpointName = "PostExternalAccountsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/external_accounts/{id}"
  , endpointTable = "stripe_post_external_accounts_id"
  }

-- | Update a bank account
postexternalaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postexternalaccountsid env call = runStripeRequest env postexternalaccountsidEndpoint call

externalAccountsEndpoints :: [StripeEndpoint]
externalAccountsEndpoints =
  [ postexternalaccountsidEndpoint
  ]

externalAccountsEndpointMap :: [(Text, StripeEndpoint)]
externalAccountsEndpointMap =
  [ ("PostExternalAccountsId", postexternalaccountsidEndpoint)
  ]
