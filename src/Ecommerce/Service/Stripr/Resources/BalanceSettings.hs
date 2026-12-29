{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.BalanceSettings
  ( getbalancesettings
  , postbalancesettings
  , balanceSettingsEndpoints
  , balanceSettingsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getbalancesettingsEndpoint :: StripeEndpoint
getbalancesettingsEndpoint = StripeEndpoint
  { endpointResource = "balance_settings"
  , endpointName = "GetBalanceSettings"
  , endpointMethod = "GET"
  , endpointPath = "/v1/balance_settings"
  , endpointTable = "stripe_get_balance_settings"
  }

-- | Retrieve balance settings
getbalancesettings :: AppEnv -> StripeCall -> IO (Either Text Value)
getbalancesettings env call = runStripeRequest env getbalancesettingsEndpoint call

postbalancesettingsEndpoint :: StripeEndpoint
postbalancesettingsEndpoint = StripeEndpoint
  { endpointResource = "balance_settings"
  , endpointName = "PostBalanceSettings"
  , endpointMethod = "POST"
  , endpointPath = "/v1/balance_settings"
  , endpointTable = "stripe_post_balance_settings"
  }

-- | Update balance settings
postbalancesettings :: AppEnv -> StripeCall -> IO (Either Text Value)
postbalancesettings env call = runStripeRequest env postbalancesettingsEndpoint call

balanceSettingsEndpoints :: [StripeEndpoint]
balanceSettingsEndpoints =
  [ getbalancesettingsEndpoint
  , postbalancesettingsEndpoint
  ]

balanceSettingsEndpointMap :: [(Text, StripeEndpoint)]
balanceSettingsEndpointMap =
  [ ("GetBalanceSettings", getbalancesettingsEndpoint)
  , ("PostBalanceSettings", postbalancesettingsEndpoint)
  ]
