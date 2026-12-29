{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.FinancialConnections
  ( getfinancialconnectionsaccounts
  , getfinancialconnectionsaccountsaccount
  , postfinancialconnectionsaccountsaccountdisconnect
  , getfinancialconnectionsaccountsaccountowners
  , postfinancialconnectionsaccountsaccountrefresh
  , postfinancialconnectionsaccountsaccountsubscribe
  , postfinancialconnectionsaccountsaccountunsubscribe
  , postfinancialconnectionssessions
  , getfinancialconnectionssessionssession
  , getfinancialconnectionstransactions
  , getfinancialconnectionstransactionstransaction
  , financialConnectionsEndpoints
  , financialConnectionsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getfinancialconnectionsaccountsEndpoint :: StripeEndpoint
getfinancialconnectionsaccountsEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "GetFinancialConnectionsAccounts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/financial_connections/accounts"
  , endpointTable = "stripe_get_financial_connections_accounts"
  }

-- | List Accounts
getfinancialconnectionsaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
getfinancialconnectionsaccounts env call = runStripeRequest env getfinancialconnectionsaccountsEndpoint call

getfinancialconnectionsaccountsaccountEndpoint :: StripeEndpoint
getfinancialconnectionsaccountsaccountEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "GetFinancialConnectionsAccountsAccount"
  , endpointMethod = "GET"
  , endpointPath = "/v1/financial_connections/accounts/{account}"
  , endpointTable = "stripe_get_financial_connections_accounts_account"
  }

-- | Retrieve an Account
getfinancialconnectionsaccountsaccount :: AppEnv -> StripeCall -> IO (Either Text Value)
getfinancialconnectionsaccountsaccount env call = runStripeRequest env getfinancialconnectionsaccountsaccountEndpoint call

postfinancialconnectionsaccountsaccountdisconnectEndpoint :: StripeEndpoint
postfinancialconnectionsaccountsaccountdisconnectEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "PostFinancialConnectionsAccountsAccountDisconnect"
  , endpointMethod = "POST"
  , endpointPath = "/v1/financial_connections/accounts/{account}/disconnect"
  , endpointTable = "stripe_post_financial_connections_accounts_account_disconnect"
  }

-- | Disconnect an Account
postfinancialconnectionsaccountsaccountdisconnect :: AppEnv -> StripeCall -> IO (Either Text Value)
postfinancialconnectionsaccountsaccountdisconnect env call = runStripeRequest env postfinancialconnectionsaccountsaccountdisconnectEndpoint call

getfinancialconnectionsaccountsaccountownersEndpoint :: StripeEndpoint
getfinancialconnectionsaccountsaccountownersEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "GetFinancialConnectionsAccountsAccountOwners"
  , endpointMethod = "GET"
  , endpointPath = "/v1/financial_connections/accounts/{account}/owners"
  , endpointTable = "stripe_get_financial_connections_accounts_account_owners"
  }

-- | List Account Owners
getfinancialconnectionsaccountsaccountowners :: AppEnv -> StripeCall -> IO (Either Text Value)
getfinancialconnectionsaccountsaccountowners env call = runStripeRequest env getfinancialconnectionsaccountsaccountownersEndpoint call

postfinancialconnectionsaccountsaccountrefreshEndpoint :: StripeEndpoint
postfinancialconnectionsaccountsaccountrefreshEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "PostFinancialConnectionsAccountsAccountRefresh"
  , endpointMethod = "POST"
  , endpointPath = "/v1/financial_connections/accounts/{account}/refresh"
  , endpointTable = "stripe_post_financial_connections_accounts_account_refresh"
  }

-- | Refresh Account data
postfinancialconnectionsaccountsaccountrefresh :: AppEnv -> StripeCall -> IO (Either Text Value)
postfinancialconnectionsaccountsaccountrefresh env call = runStripeRequest env postfinancialconnectionsaccountsaccountrefreshEndpoint call

postfinancialconnectionsaccountsaccountsubscribeEndpoint :: StripeEndpoint
postfinancialconnectionsaccountsaccountsubscribeEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "PostFinancialConnectionsAccountsAccountSubscribe"
  , endpointMethod = "POST"
  , endpointPath = "/v1/financial_connections/accounts/{account}/subscribe"
  , endpointTable = "stripe_post_financial_connections_accounts_account_subscribe"
  }

-- | Subscribe to data refreshes for an Account
postfinancialconnectionsaccountsaccountsubscribe :: AppEnv -> StripeCall -> IO (Either Text Value)
postfinancialconnectionsaccountsaccountsubscribe env call = runStripeRequest env postfinancialconnectionsaccountsaccountsubscribeEndpoint call

postfinancialconnectionsaccountsaccountunsubscribeEndpoint :: StripeEndpoint
postfinancialconnectionsaccountsaccountunsubscribeEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "PostFinancialConnectionsAccountsAccountUnsubscribe"
  , endpointMethod = "POST"
  , endpointPath = "/v1/financial_connections/accounts/{account}/unsubscribe"
  , endpointTable = "stripe_post_financial_connections_accounts_account_unsubscribe"
  }

-- | Unsubscribe from data refreshes for an Account
postfinancialconnectionsaccountsaccountunsubscribe :: AppEnv -> StripeCall -> IO (Either Text Value)
postfinancialconnectionsaccountsaccountunsubscribe env call = runStripeRequest env postfinancialconnectionsaccountsaccountunsubscribeEndpoint call

postfinancialconnectionssessionsEndpoint :: StripeEndpoint
postfinancialconnectionssessionsEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "PostFinancialConnectionsSessions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/financial_connections/sessions"
  , endpointTable = "stripe_post_financial_connections_sessions"
  }

-- | Create a Session
postfinancialconnectionssessions :: AppEnv -> StripeCall -> IO (Either Text Value)
postfinancialconnectionssessions env call = runStripeRequest env postfinancialconnectionssessionsEndpoint call

getfinancialconnectionssessionssessionEndpoint :: StripeEndpoint
getfinancialconnectionssessionssessionEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "GetFinancialConnectionsSessionsSession"
  , endpointMethod = "GET"
  , endpointPath = "/v1/financial_connections/sessions/{session}"
  , endpointTable = "stripe_get_financial_connections_sessions_session"
  }

-- | Retrieve a Session
getfinancialconnectionssessionssession :: AppEnv -> StripeCall -> IO (Either Text Value)
getfinancialconnectionssessionssession env call = runStripeRequest env getfinancialconnectionssessionssessionEndpoint call

getfinancialconnectionstransactionsEndpoint :: StripeEndpoint
getfinancialconnectionstransactionsEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "GetFinancialConnectionsTransactions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/financial_connections/transactions"
  , endpointTable = "stripe_get_financial_connections_transactions"
  }

-- | List Transactions
getfinancialconnectionstransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
getfinancialconnectionstransactions env call = runStripeRequest env getfinancialconnectionstransactionsEndpoint call

getfinancialconnectionstransactionstransactionEndpoint :: StripeEndpoint
getfinancialconnectionstransactionstransactionEndpoint = StripeEndpoint
  { endpointResource = "financial_connections"
  , endpointName = "GetFinancialConnectionsTransactionsTransaction"
  , endpointMethod = "GET"
  , endpointPath = "/v1/financial_connections/transactions/{transaction}"
  , endpointTable = "stripe_get_financial_connections_transactions_transaction"
  }

-- | Retrieve a Transaction
getfinancialconnectionstransactionstransaction :: AppEnv -> StripeCall -> IO (Either Text Value)
getfinancialconnectionstransactionstransaction env call = runStripeRequest env getfinancialconnectionstransactionstransactionEndpoint call

financialConnectionsEndpoints :: [StripeEndpoint]
financialConnectionsEndpoints =
  [ getfinancialconnectionsaccountsEndpoint
  , getfinancialconnectionsaccountsaccountEndpoint
  , postfinancialconnectionsaccountsaccountdisconnectEndpoint
  , getfinancialconnectionsaccountsaccountownersEndpoint
  , postfinancialconnectionsaccountsaccountrefreshEndpoint
  , postfinancialconnectionsaccountsaccountsubscribeEndpoint
  , postfinancialconnectionsaccountsaccountunsubscribeEndpoint
  , postfinancialconnectionssessionsEndpoint
  , getfinancialconnectionssessionssessionEndpoint
  , getfinancialconnectionstransactionsEndpoint
  , getfinancialconnectionstransactionstransactionEndpoint
  ]

financialConnectionsEndpointMap :: [(Text, StripeEndpoint)]
financialConnectionsEndpointMap =
  [ ("GetFinancialConnectionsAccounts", getfinancialconnectionsaccountsEndpoint)
  , ("GetFinancialConnectionsAccountsAccount", getfinancialconnectionsaccountsaccountEndpoint)
  , ("PostFinancialConnectionsAccountsAccountDisconnect", postfinancialconnectionsaccountsaccountdisconnectEndpoint)
  , ("GetFinancialConnectionsAccountsAccountOwners", getfinancialconnectionsaccountsaccountownersEndpoint)
  , ("PostFinancialConnectionsAccountsAccountRefresh", postfinancialconnectionsaccountsaccountrefreshEndpoint)
  , ("PostFinancialConnectionsAccountsAccountSubscribe", postfinancialconnectionsaccountsaccountsubscribeEndpoint)
  , ("PostFinancialConnectionsAccountsAccountUnsubscribe", postfinancialconnectionsaccountsaccountunsubscribeEndpoint)
  , ("PostFinancialConnectionsSessions", postfinancialconnectionssessionsEndpoint)
  , ("GetFinancialConnectionsSessionsSession", getfinancialconnectionssessionssessionEndpoint)
  , ("GetFinancialConnectionsTransactions", getfinancialconnectionstransactionsEndpoint)
  , ("GetFinancialConnectionsTransactionsTransaction", getfinancialconnectionstransactionstransactionEndpoint)
  ]
