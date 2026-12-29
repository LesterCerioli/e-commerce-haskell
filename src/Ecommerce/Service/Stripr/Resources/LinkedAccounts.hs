{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.LinkedAccounts
  ( getlinkedaccounts
  , getlinkedaccountsaccount
  , postlinkedaccountsaccountdisconnect
  , getlinkedaccountsaccountowners
  , postlinkedaccountsaccountrefresh
  , linkedAccountsEndpoints
  , linkedAccountsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getlinkedaccountsEndpoint :: StripeEndpoint
getlinkedaccountsEndpoint = StripeEndpoint
  { endpointResource = "linked_accounts"
  , endpointName = "GetLinkedAccounts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/linked_accounts"
  , endpointTable = "stripe_get_linked_accounts"
  }

-- | List Accounts
getlinkedaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
getlinkedaccounts env call = runStripeRequest env getlinkedaccountsEndpoint call

getlinkedaccountsaccountEndpoint :: StripeEndpoint
getlinkedaccountsaccountEndpoint = StripeEndpoint
  { endpointResource = "linked_accounts"
  , endpointName = "GetLinkedAccountsAccount"
  , endpointMethod = "GET"
  , endpointPath = "/v1/linked_accounts/{account}"
  , endpointTable = "stripe_get_linked_accounts_account"
  }

-- | Retrieve an Account
getlinkedaccountsaccount :: AppEnv -> StripeCall -> IO (Either Text Value)
getlinkedaccountsaccount env call = runStripeRequest env getlinkedaccountsaccountEndpoint call

postlinkedaccountsaccountdisconnectEndpoint :: StripeEndpoint
postlinkedaccountsaccountdisconnectEndpoint = StripeEndpoint
  { endpointResource = "linked_accounts"
  , endpointName = "PostLinkedAccountsAccountDisconnect"
  , endpointMethod = "POST"
  , endpointPath = "/v1/linked_accounts/{account}/disconnect"
  , endpointTable = "stripe_post_linked_accounts_account_disconnect"
  }

-- | Disconnect an Account
postlinkedaccountsaccountdisconnect :: AppEnv -> StripeCall -> IO (Either Text Value)
postlinkedaccountsaccountdisconnect env call = runStripeRequest env postlinkedaccountsaccountdisconnectEndpoint call

getlinkedaccountsaccountownersEndpoint :: StripeEndpoint
getlinkedaccountsaccountownersEndpoint = StripeEndpoint
  { endpointResource = "linked_accounts"
  , endpointName = "GetLinkedAccountsAccountOwners"
  , endpointMethod = "GET"
  , endpointPath = "/v1/linked_accounts/{account}/owners"
  , endpointTable = "stripe_get_linked_accounts_account_owners"
  }

-- | List Account Owners
getlinkedaccountsaccountowners :: AppEnv -> StripeCall -> IO (Either Text Value)
getlinkedaccountsaccountowners env call = runStripeRequest env getlinkedaccountsaccountownersEndpoint call

postlinkedaccountsaccountrefreshEndpoint :: StripeEndpoint
postlinkedaccountsaccountrefreshEndpoint = StripeEndpoint
  { endpointResource = "linked_accounts"
  , endpointName = "PostLinkedAccountsAccountRefresh"
  , endpointMethod = "POST"
  , endpointPath = "/v1/linked_accounts/{account}/refresh"
  , endpointTable = "stripe_post_linked_accounts_account_refresh"
  }

-- | Refresh Account data
postlinkedaccountsaccountrefresh :: AppEnv -> StripeCall -> IO (Either Text Value)
postlinkedaccountsaccountrefresh env call = runStripeRequest env postlinkedaccountsaccountrefreshEndpoint call

linkedAccountsEndpoints :: [StripeEndpoint]
linkedAccountsEndpoints =
  [ getlinkedaccountsEndpoint
  , getlinkedaccountsaccountEndpoint
  , postlinkedaccountsaccountdisconnectEndpoint
  , getlinkedaccountsaccountownersEndpoint
  , postlinkedaccountsaccountrefreshEndpoint
  ]

linkedAccountsEndpointMap :: [(Text, StripeEndpoint)]
linkedAccountsEndpointMap =
  [ ("GetLinkedAccounts", getlinkedaccountsEndpoint)
  , ("GetLinkedAccountsAccount", getlinkedaccountsaccountEndpoint)
  , ("PostLinkedAccountsAccountDisconnect", postlinkedaccountsaccountdisconnectEndpoint)
  , ("GetLinkedAccountsAccountOwners", getlinkedaccountsaccountownersEndpoint)
  , ("PostLinkedAccountsAccountRefresh", postlinkedaccountsaccountrefreshEndpoint)
  ]
