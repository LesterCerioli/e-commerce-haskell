{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.BalanceTransactions
  ( getbalancetransactions
  , getbalancetransactionsid
  , balanceTransactionsEndpoints
  , balanceTransactionsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getbalancetransactionsEndpoint :: StripeEndpoint
getbalancetransactionsEndpoint = StripeEndpoint
  { endpointResource = "balance_transactions"
  , endpointName = "GetBalanceTransactions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/balance_transactions"
  , endpointTable = "stripe_get_balance_transactions"
  }

-- | List all balance transactions
getbalancetransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
getbalancetransactions env call = runStripeRequest env getbalancetransactionsEndpoint call

getbalancetransactionsidEndpoint :: StripeEndpoint
getbalancetransactionsidEndpoint = StripeEndpoint
  { endpointResource = "balance_transactions"
  , endpointName = "GetBalanceTransactionsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/balance_transactions/{id}"
  , endpointTable = "stripe_get_balance_transactions_id"
  }

-- | Retrieve a balance transaction
getbalancetransactionsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getbalancetransactionsid env call = runStripeRequest env getbalancetransactionsidEndpoint call

balanceTransactionsEndpoints :: [StripeEndpoint]
balanceTransactionsEndpoints =
  [ getbalancetransactionsEndpoint
  , getbalancetransactionsidEndpoint
  ]

balanceTransactionsEndpointMap :: [(Text, StripeEndpoint)]
balanceTransactionsEndpointMap =
  [ ("GetBalanceTransactions", getbalancetransactionsEndpoint)
  , ("GetBalanceTransactionsId", getbalancetransactionsidEndpoint)
  ]
