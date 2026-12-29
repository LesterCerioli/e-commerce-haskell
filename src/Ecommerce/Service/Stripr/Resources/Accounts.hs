{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Accounts
  ( getaccounts
  , postaccounts
  , deleteaccountsaccount
  , getaccountsaccount
  , postaccountsaccount
  , postaccountsaccountbankaccounts
  , deleteaccountsaccountbankaccountsid
  , getaccountsaccountbankaccountsid
  , postaccountsaccountbankaccountsid
  , getaccountsaccountcapabilities
  , getaccountsaccountcapabilitiescapability
  , postaccountsaccountcapabilitiescapability
  , getaccountsaccountexternalaccounts
  , postaccountsaccountexternalaccounts
  , deleteaccountsaccountexternalaccountsid
  , getaccountsaccountexternalaccountsid
  , postaccountsaccountexternalaccountsid
  , postaccountsaccountloginlinks
  , getaccountsaccountpeople
  , postaccountsaccountpeople
  , deleteaccountsaccountpeopleperson
  , getaccountsaccountpeopleperson
  , postaccountsaccountpeopleperson
  , getaccountsaccountpersons
  , postaccountsaccountpersons
  , deleteaccountsaccountpersonsperson
  , getaccountsaccountpersonsperson
  , postaccountsaccountpersonsperson
  , postaccountsaccountreject
  , postaccountsaccountunreject
  , accountsEndpoints
  , accountsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getaccountsEndpoint :: StripeEndpoint
getaccountsEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccounts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts"
  , endpointTable = "stripe_get_accounts"
  }

-- | List all connected accounts
getaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccounts env call = runStripeRequest env getaccountsEndpoint call

postaccountsEndpoint :: StripeEndpoint
postaccountsEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccounts"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts"
  , endpointTable = "stripe_post_accounts"
  }

-- | Create an account
postaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccounts env call = runStripeRequest env postaccountsEndpoint call

deleteaccountsaccountEndpoint :: StripeEndpoint
deleteaccountsaccountEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "DeleteAccountsAccount"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/accounts/{account}"
  , endpointTable = "stripe_delete_accounts_account"
  }

-- | Delete an account
deleteaccountsaccount :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteaccountsaccount env call = runStripeRequest env deleteaccountsaccountEndpoint call

getaccountsaccountEndpoint :: StripeEndpoint
getaccountsaccountEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccount"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}"
  , endpointTable = "stripe_get_accounts_account"
  }

-- | Retrieve account
getaccountsaccount :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccount env call = runStripeRequest env getaccountsaccountEndpoint call

postaccountsaccountEndpoint :: StripeEndpoint
postaccountsaccountEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccount"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}"
  , endpointTable = "stripe_post_accounts_account"
  }

-- | Update an account
postaccountsaccount :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccount env call = runStripeRequest env postaccountsaccountEndpoint call

postaccountsaccountbankaccountsEndpoint :: StripeEndpoint
postaccountsaccountbankaccountsEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountBankAccounts"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/bank_accounts"
  , endpointTable = "stripe_post_accounts_account_bank_accounts"
  }

-- | Create an external account
postaccountsaccountbankaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountbankaccounts env call = runStripeRequest env postaccountsaccountbankaccountsEndpoint call

deleteaccountsaccountbankaccountsidEndpoint :: StripeEndpoint
deleteaccountsaccountbankaccountsidEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "DeleteAccountsAccountBankAccountsId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/accounts/{account}/bank_accounts/{id}"
  , endpointTable = "stripe_delete_accounts_account_bank_accounts_id"
  }

-- | Delete an external account
deleteaccountsaccountbankaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteaccountsaccountbankaccountsid env call = runStripeRequest env deleteaccountsaccountbankaccountsidEndpoint call

getaccountsaccountbankaccountsidEndpoint :: StripeEndpoint
getaccountsaccountbankaccountsidEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountBankAccountsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/bank_accounts/{id}"
  , endpointTable = "stripe_get_accounts_account_bank_accounts_id"
  }

-- | Retrieve an external account
getaccountsaccountbankaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountbankaccountsid env call = runStripeRequest env getaccountsaccountbankaccountsidEndpoint call

postaccountsaccountbankaccountsidEndpoint :: StripeEndpoint
postaccountsaccountbankaccountsidEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountBankAccountsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/bank_accounts/{id}"
  , endpointTable = "stripe_post_accounts_account_bank_accounts_id"
  }

-- | Update a bank account
postaccountsaccountbankaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountbankaccountsid env call = runStripeRequest env postaccountsaccountbankaccountsidEndpoint call

getaccountsaccountcapabilitiesEndpoint :: StripeEndpoint
getaccountsaccountcapabilitiesEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountCapabilities"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/capabilities"
  , endpointTable = "stripe_get_accounts_account_capabilities"
  }

-- | List all account capabilities
getaccountsaccountcapabilities :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountcapabilities env call = runStripeRequest env getaccountsaccountcapabilitiesEndpoint call

getaccountsaccountcapabilitiescapabilityEndpoint :: StripeEndpoint
getaccountsaccountcapabilitiescapabilityEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountCapabilitiesCapability"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/capabilities/{capability}"
  , endpointTable = "stripe_get_accounts_account_capabilities_capability"
  }

-- | Retrieve an Account Capability
getaccountsaccountcapabilitiescapability :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountcapabilitiescapability env call = runStripeRequest env getaccountsaccountcapabilitiescapabilityEndpoint call

postaccountsaccountcapabilitiescapabilityEndpoint :: StripeEndpoint
postaccountsaccountcapabilitiescapabilityEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountCapabilitiesCapability"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/capabilities/{capability}"
  , endpointTable = "stripe_post_accounts_account_capabilities_capability"
  }

-- | Update an Account Capability
postaccountsaccountcapabilitiescapability :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountcapabilitiescapability env call = runStripeRequest env postaccountsaccountcapabilitiescapabilityEndpoint call

getaccountsaccountexternalaccountsEndpoint :: StripeEndpoint
getaccountsaccountexternalaccountsEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountExternalAccounts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/external_accounts"
  , endpointTable = "stripe_get_accounts_account_external_accounts"
  }

-- | List all external accounts
getaccountsaccountexternalaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountexternalaccounts env call = runStripeRequest env getaccountsaccountexternalaccountsEndpoint call

postaccountsaccountexternalaccountsEndpoint :: StripeEndpoint
postaccountsaccountexternalaccountsEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountExternalAccounts"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/external_accounts"
  , endpointTable = "stripe_post_accounts_account_external_accounts"
  }

-- | Create an external account
postaccountsaccountexternalaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountexternalaccounts env call = runStripeRequest env postaccountsaccountexternalaccountsEndpoint call

deleteaccountsaccountexternalaccountsidEndpoint :: StripeEndpoint
deleteaccountsaccountexternalaccountsidEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "DeleteAccountsAccountExternalAccountsId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/accounts/{account}/external_accounts/{id}"
  , endpointTable = "stripe_delete_accounts_account_external_accounts_id"
  }

-- | Delete an external account
deleteaccountsaccountexternalaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteaccountsaccountexternalaccountsid env call = runStripeRequest env deleteaccountsaccountexternalaccountsidEndpoint call

getaccountsaccountexternalaccountsidEndpoint :: StripeEndpoint
getaccountsaccountexternalaccountsidEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountExternalAccountsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/external_accounts/{id}"
  , endpointTable = "stripe_get_accounts_account_external_accounts_id"
  }

-- | Retrieve an external account
getaccountsaccountexternalaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountexternalaccountsid env call = runStripeRequest env getaccountsaccountexternalaccountsidEndpoint call

postaccountsaccountexternalaccountsidEndpoint :: StripeEndpoint
postaccountsaccountexternalaccountsidEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountExternalAccountsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/external_accounts/{id}"
  , endpointTable = "stripe_post_accounts_account_external_accounts_id"
  }

-- | Update a bank account
postaccountsaccountexternalaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountexternalaccountsid env call = runStripeRequest env postaccountsaccountexternalaccountsidEndpoint call

postaccountsaccountloginlinksEndpoint :: StripeEndpoint
postaccountsaccountloginlinksEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountLoginLinks"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/login_links"
  , endpointTable = "stripe_post_accounts_account_login_links"
  }

-- | Create a login link
postaccountsaccountloginlinks :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountloginlinks env call = runStripeRequest env postaccountsaccountloginlinksEndpoint call

getaccountsaccountpeopleEndpoint :: StripeEndpoint
getaccountsaccountpeopleEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountPeople"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/people"
  , endpointTable = "stripe_get_accounts_account_people"
  }

-- | List all persons
getaccountsaccountpeople :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountpeople env call = runStripeRequest env getaccountsaccountpeopleEndpoint call

postaccountsaccountpeopleEndpoint :: StripeEndpoint
postaccountsaccountpeopleEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountPeople"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/people"
  , endpointTable = "stripe_post_accounts_account_people"
  }

-- | Create a person
postaccountsaccountpeople :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountpeople env call = runStripeRequest env postaccountsaccountpeopleEndpoint call

deleteaccountsaccountpeoplepersonEndpoint :: StripeEndpoint
deleteaccountsaccountpeoplepersonEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "DeleteAccountsAccountPeoplePerson"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/accounts/{account}/people/{person}"
  , endpointTable = "stripe_delete_accounts_account_people_person"
  }

-- | Delete a person
deleteaccountsaccountpeopleperson :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteaccountsaccountpeopleperson env call = runStripeRequest env deleteaccountsaccountpeoplepersonEndpoint call

getaccountsaccountpeoplepersonEndpoint :: StripeEndpoint
getaccountsaccountpeoplepersonEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountPeoplePerson"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/people/{person}"
  , endpointTable = "stripe_get_accounts_account_people_person"
  }

-- | Retrieve a person
getaccountsaccountpeopleperson :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountpeopleperson env call = runStripeRequest env getaccountsaccountpeoplepersonEndpoint call

postaccountsaccountpeoplepersonEndpoint :: StripeEndpoint
postaccountsaccountpeoplepersonEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountPeoplePerson"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/people/{person}"
  , endpointTable = "stripe_post_accounts_account_people_person"
  }

-- | Update a person
postaccountsaccountpeopleperson :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountpeopleperson env call = runStripeRequest env postaccountsaccountpeoplepersonEndpoint call

getaccountsaccountpersonsEndpoint :: StripeEndpoint
getaccountsaccountpersonsEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountPersons"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/persons"
  , endpointTable = "stripe_get_accounts_account_persons"
  }

-- | List all persons
getaccountsaccountpersons :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountpersons env call = runStripeRequest env getaccountsaccountpersonsEndpoint call

postaccountsaccountpersonsEndpoint :: StripeEndpoint
postaccountsaccountpersonsEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountPersons"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/persons"
  , endpointTable = "stripe_post_accounts_account_persons"
  }

-- | Create a person
postaccountsaccountpersons :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountpersons env call = runStripeRequest env postaccountsaccountpersonsEndpoint call

deleteaccountsaccountpersonspersonEndpoint :: StripeEndpoint
deleteaccountsaccountpersonspersonEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "DeleteAccountsAccountPersonsPerson"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/accounts/{account}/persons/{person}"
  , endpointTable = "stripe_delete_accounts_account_persons_person"
  }

-- | Delete a person
deleteaccountsaccountpersonsperson :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteaccountsaccountpersonsperson env call = runStripeRequest env deleteaccountsaccountpersonspersonEndpoint call

getaccountsaccountpersonspersonEndpoint :: StripeEndpoint
getaccountsaccountpersonspersonEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "GetAccountsAccountPersonsPerson"
  , endpointMethod = "GET"
  , endpointPath = "/v1/accounts/{account}/persons/{person}"
  , endpointTable = "stripe_get_accounts_account_persons_person"
  }

-- | Retrieve a person
getaccountsaccountpersonsperson :: AppEnv -> StripeCall -> IO (Either Text Value)
getaccountsaccountpersonsperson env call = runStripeRequest env getaccountsaccountpersonspersonEndpoint call

postaccountsaccountpersonspersonEndpoint :: StripeEndpoint
postaccountsaccountpersonspersonEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountPersonsPerson"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/persons/{person}"
  , endpointTable = "stripe_post_accounts_account_persons_person"
  }

-- | Update a person
postaccountsaccountpersonsperson :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountpersonsperson env call = runStripeRequest env postaccountsaccountpersonspersonEndpoint call

postaccountsaccountrejectEndpoint :: StripeEndpoint
postaccountsaccountrejectEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountReject"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/reject"
  , endpointTable = "stripe_post_accounts_account_reject"
  }

-- | Reject an account
postaccountsaccountreject :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountreject env call = runStripeRequest env postaccountsaccountrejectEndpoint call

postaccountsaccountunrejectEndpoint :: StripeEndpoint
postaccountsaccountunrejectEndpoint = StripeEndpoint
  { endpointResource = "accounts"
  , endpointName = "PostAccountsAccountUnreject"
  , endpointMethod = "POST"
  , endpointPath = "/v1/accounts/{account}/unreject"
  , endpointTable = "stripe_post_accounts_account_unreject"
  }

-- | Unreject an account
postaccountsaccountunreject :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsaccountunreject env call = runStripeRequest env postaccountsaccountunrejectEndpoint call

accountsEndpoints :: [StripeEndpoint]
accountsEndpoints =
  [ getaccountsEndpoint
  , postaccountsEndpoint
  , deleteaccountsaccountEndpoint
  , getaccountsaccountEndpoint
  , postaccountsaccountEndpoint
  , postaccountsaccountbankaccountsEndpoint
  , deleteaccountsaccountbankaccountsidEndpoint
  , getaccountsaccountbankaccountsidEndpoint
  , postaccountsaccountbankaccountsidEndpoint
  , getaccountsaccountcapabilitiesEndpoint
  , getaccountsaccountcapabilitiescapabilityEndpoint
  , postaccountsaccountcapabilitiescapabilityEndpoint
  , getaccountsaccountexternalaccountsEndpoint
  , postaccountsaccountexternalaccountsEndpoint
  , deleteaccountsaccountexternalaccountsidEndpoint
  , getaccountsaccountexternalaccountsidEndpoint
  , postaccountsaccountexternalaccountsidEndpoint
  , postaccountsaccountloginlinksEndpoint
  , getaccountsaccountpeopleEndpoint
  , postaccountsaccountpeopleEndpoint
  , deleteaccountsaccountpeoplepersonEndpoint
  , getaccountsaccountpeoplepersonEndpoint
  , postaccountsaccountpeoplepersonEndpoint
  , getaccountsaccountpersonsEndpoint
  , postaccountsaccountpersonsEndpoint
  , deleteaccountsaccountpersonspersonEndpoint
  , getaccountsaccountpersonspersonEndpoint
  , postaccountsaccountpersonspersonEndpoint
  , postaccountsaccountrejectEndpoint
  , postaccountsaccountunrejectEndpoint
  ]

accountsEndpointMap :: [(Text, StripeEndpoint)]
accountsEndpointMap =
  [ ("GetAccounts", getaccountsEndpoint)
  , ("PostAccounts", postaccountsEndpoint)
  , ("DeleteAccountsAccount", deleteaccountsaccountEndpoint)
  , ("GetAccountsAccount", getaccountsaccountEndpoint)
  , ("PostAccountsAccount", postaccountsaccountEndpoint)
  , ("PostAccountsAccountBankAccounts", postaccountsaccountbankaccountsEndpoint)
  , ("DeleteAccountsAccountBankAccountsId", deleteaccountsaccountbankaccountsidEndpoint)
  , ("GetAccountsAccountBankAccountsId", getaccountsaccountbankaccountsidEndpoint)
  , ("PostAccountsAccountBankAccountsId", postaccountsaccountbankaccountsidEndpoint)
  , ("GetAccountsAccountCapabilities", getaccountsaccountcapabilitiesEndpoint)
  , ("GetAccountsAccountCapabilitiesCapability", getaccountsaccountcapabilitiescapabilityEndpoint)
  , ("PostAccountsAccountCapabilitiesCapability", postaccountsaccountcapabilitiescapabilityEndpoint)
  , ("GetAccountsAccountExternalAccounts", getaccountsaccountexternalaccountsEndpoint)
  , ("PostAccountsAccountExternalAccounts", postaccountsaccountexternalaccountsEndpoint)
  , ("DeleteAccountsAccountExternalAccountsId", deleteaccountsaccountexternalaccountsidEndpoint)
  , ("GetAccountsAccountExternalAccountsId", getaccountsaccountexternalaccountsidEndpoint)
  , ("PostAccountsAccountExternalAccountsId", postaccountsaccountexternalaccountsidEndpoint)
  , ("PostAccountsAccountLoginLinks", postaccountsaccountloginlinksEndpoint)
  , ("GetAccountsAccountPeople", getaccountsaccountpeopleEndpoint)
  , ("PostAccountsAccountPeople", postaccountsaccountpeopleEndpoint)
  , ("DeleteAccountsAccountPeoplePerson", deleteaccountsaccountpeoplepersonEndpoint)
  , ("GetAccountsAccountPeoplePerson", getaccountsaccountpeoplepersonEndpoint)
  , ("PostAccountsAccountPeoplePerson", postaccountsaccountpeoplepersonEndpoint)
  , ("GetAccountsAccountPersons", getaccountsaccountpersonsEndpoint)
  , ("PostAccountsAccountPersons", postaccountsaccountpersonsEndpoint)
  , ("DeleteAccountsAccountPersonsPerson", deleteaccountsaccountpersonspersonEndpoint)
  , ("GetAccountsAccountPersonsPerson", getaccountsaccountpersonspersonEndpoint)
  , ("PostAccountsAccountPersonsPerson", postaccountsaccountpersonspersonEndpoint)
  , ("PostAccountsAccountReject", postaccountsaccountrejectEndpoint)
  , ("PostAccountsAccountUnreject", postaccountsaccountunrejectEndpoint)
  ]
