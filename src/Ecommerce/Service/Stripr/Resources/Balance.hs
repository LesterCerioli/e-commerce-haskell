{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Balance
  ( getbalance
  , getbalancehistory
  , getbalancehistoryid
  , balanceEndpoints
  , balanceEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getbalanceEndpoint :: StripeEndpoint
getbalanceEndpoint = StripeEndpoint
  { endpointResource = "balance"
  , endpointName = "GetBalance"
  , endpointMethod = "GET"
  , endpointPath = "/v1/balance"
  , endpointTable = "stripe_get_balance"
  }

-- | Retrieve balance
getbalance :: AppEnv -> StripeCall -> IO (Either Text Value)
getbalance env call = runStripeRequest env getbalanceEndpoint call

getbalancehistoryEndpoint :: StripeEndpoint
getbalancehistoryEndpoint = StripeEndpoint
  { endpointResource = "balance"
  , endpointName = "GetBalanceHistory"
  , endpointMethod = "GET"
  , endpointPath = "/v1/balance/history"
  , endpointTable = "stripe_get_balance_history"
  }

-- | List all balance transactions
getbalancehistory :: AppEnv -> StripeCall -> IO (Either Text Value)
getbalancehistory env call = runStripeRequest env getbalancehistoryEndpoint call

getbalancehistoryidEndpoint :: StripeEndpoint
getbalancehistoryidEndpoint = StripeEndpoint
  { endpointResource = "balance"
  , endpointName = "GetBalanceHistoryId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/balance/history/{id}"
  , endpointTable = "stripe_get_balance_history_id"
  }

-- | Retrieve a balance transaction
getbalancehistoryid :: AppEnv -> StripeCall -> IO (Either Text Value)
getbalancehistoryid env call = runStripeRequest env getbalancehistoryidEndpoint call

balanceEndpoints :: [StripeEndpoint]
balanceEndpoints =
  [ getbalanceEndpoint
  , getbalancehistoryEndpoint
  , getbalancehistoryidEndpoint
  ]

balanceEndpointMap :: [(Text, StripeEndpoint)]
balanceEndpointMap =
  [ ("GetBalance", getbalanceEndpoint)
  , ("GetBalanceHistory", getbalancehistoryEndpoint)
  , ("GetBalanceHistoryId", getbalancehistoryidEndpoint)
  ]
