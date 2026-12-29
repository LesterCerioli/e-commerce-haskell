{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Customers
  ( getcustomers
  , postcustomers
  , getcustomerssearch
  , deletecustomerscustomer
  , getcustomerscustomer
  , postcustomerscustomer
  , getcustomerscustomerbalancetransactions
  , postcustomerscustomerbalancetransactions
  , getcustomerscustomerbalancetransactionstransaction
  , postcustomerscustomerbalancetransactionstransaction
  , getcustomerscustomerbankaccounts
  , postcustomerscustomerbankaccounts
  , deletecustomerscustomerbankaccountsid
  , getcustomerscustomerbankaccountsid
  , postcustomerscustomerbankaccountsid
  , postcustomerscustomerbankaccountsidverify
  , getcustomerscustomercards
  , postcustomerscustomercards
  , deletecustomerscustomercardsid
  , getcustomerscustomercardsid
  , postcustomerscustomercardsid
  , getcustomerscustomercashbalance
  , postcustomerscustomercashbalance
  , getcustomerscustomercashbalancetransactions
  , getcustomerscustomercashbalancetransactionstransaction
  , deletecustomerscustomerdiscount
  , getcustomerscustomerdiscount
  , postcustomerscustomerfundinginstructions
  , getcustomerscustomerpaymentmethods
  , getcustomerscustomerpaymentmethodspaymentmethod
  , getcustomerscustomersources
  , postcustomerscustomersources
  , deletecustomerscustomersourcesid
  , getcustomerscustomersourcesid
  , postcustomerscustomersourcesid
  , postcustomerscustomersourcesidverify
  , getcustomerscustomersubscriptions
  , postcustomerscustomersubscriptions
  , deletecustomerscustomersubscriptionssubscriptionexposedid
  , getcustomerscustomersubscriptionssubscriptionexposedid
  , postcustomerscustomersubscriptionssubscriptionexposedid
  , deletecustomerscustomersubscriptionssubscriptionexposediddiscount
  , getcustomerscustomersubscriptionssubscriptionexposediddiscount
  , getcustomerscustomertaxids
  , postcustomerscustomertaxids
  , deletecustomerscustomertaxidsid
  , getcustomerscustomertaxidsid
  , customersEndpoints
  , customersEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getcustomersEndpoint :: StripeEndpoint
getcustomersEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomers"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers"
  , endpointTable = "stripe_get_customers"
  }

-- | List all customers
getcustomers :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomers env call = runStripeRequest env getcustomersEndpoint call

postcustomersEndpoint :: StripeEndpoint
postcustomersEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomers"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers"
  , endpointTable = "stripe_post_customers"
  }

-- | Create a customer
postcustomers :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomers env call = runStripeRequest env postcustomersEndpoint call

getcustomerssearchEndpoint :: StripeEndpoint
getcustomerssearchEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersSearch"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/search"
  , endpointTable = "stripe_get_customers_search"
  }

-- | Search customers
getcustomerssearch :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerssearch env call = runStripeRequest env getcustomerssearchEndpoint call

deletecustomerscustomerEndpoint :: StripeEndpoint
deletecustomerscustomerEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "DeleteCustomersCustomer"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/customers/{customer}"
  , endpointTable = "stripe_delete_customers_customer"
  }

-- | Delete a customer
deletecustomerscustomer :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecustomerscustomer env call = runStripeRequest env deletecustomerscustomerEndpoint call

getcustomerscustomerEndpoint :: StripeEndpoint
getcustomerscustomerEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomer"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}"
  , endpointTable = "stripe_get_customers_customer"
  }

-- | Retrieve a customer
getcustomerscustomer :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomer env call = runStripeRequest env getcustomerscustomerEndpoint call

postcustomerscustomerEndpoint :: StripeEndpoint
postcustomerscustomerEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomer"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}"
  , endpointTable = "stripe_post_customers_customer"
  }

-- | Update a customer
postcustomerscustomer :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomer env call = runStripeRequest env postcustomerscustomerEndpoint call

getcustomerscustomerbalancetransactionsEndpoint :: StripeEndpoint
getcustomerscustomerbalancetransactionsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerBalanceTransactions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/balance_transactions"
  , endpointTable = "stripe_get_customers_customer_balance_transactions"
  }

-- | List customer balance transactions
getcustomerscustomerbalancetransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomerbalancetransactions env call = runStripeRequest env getcustomerscustomerbalancetransactionsEndpoint call

postcustomerscustomerbalancetransactionsEndpoint :: StripeEndpoint
postcustomerscustomerbalancetransactionsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerBalanceTransactions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/balance_transactions"
  , endpointTable = "stripe_post_customers_customer_balance_transactions"
  }

-- | Create a customer balance transaction
postcustomerscustomerbalancetransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomerbalancetransactions env call = runStripeRequest env postcustomerscustomerbalancetransactionsEndpoint call

getcustomerscustomerbalancetransactionstransactionEndpoint :: StripeEndpoint
getcustomerscustomerbalancetransactionstransactionEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerBalanceTransactionsTransaction"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/balance_transactions/{transaction}"
  , endpointTable = "stripe_get_customers_customer_balance_transactions_transaction"
  }

-- | Retrieve a customer balance transaction
getcustomerscustomerbalancetransactionstransaction :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomerbalancetransactionstransaction env call = runStripeRequest env getcustomerscustomerbalancetransactionstransactionEndpoint call

postcustomerscustomerbalancetransactionstransactionEndpoint :: StripeEndpoint
postcustomerscustomerbalancetransactionstransactionEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerBalanceTransactionsTransaction"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/balance_transactions/{transaction}"
  , endpointTable = "stripe_post_customers_customer_balance_transactions_transaction"
  }

-- | Update a customer credit balance transaction
postcustomerscustomerbalancetransactionstransaction :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomerbalancetransactionstransaction env call = runStripeRequest env postcustomerscustomerbalancetransactionstransactionEndpoint call

getcustomerscustomerbankaccountsEndpoint :: StripeEndpoint
getcustomerscustomerbankaccountsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerBankAccounts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/bank_accounts"
  , endpointTable = "stripe_get_customers_customer_bank_accounts"
  }

-- | List all bank accounts
getcustomerscustomerbankaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomerbankaccounts env call = runStripeRequest env getcustomerscustomerbankaccountsEndpoint call

postcustomerscustomerbankaccountsEndpoint :: StripeEndpoint
postcustomerscustomerbankaccountsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerBankAccounts"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/bank_accounts"
  , endpointTable = "stripe_post_customers_customer_bank_accounts"
  }

-- | Create a card
postcustomerscustomerbankaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomerbankaccounts env call = runStripeRequest env postcustomerscustomerbankaccountsEndpoint call

deletecustomerscustomerbankaccountsidEndpoint :: StripeEndpoint
deletecustomerscustomerbankaccountsidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "DeleteCustomersCustomerBankAccountsId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/customers/{customer}/bank_accounts/{id}"
  , endpointTable = "stripe_delete_customers_customer_bank_accounts_id"
  }

-- | Delete a customer source
deletecustomerscustomerbankaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecustomerscustomerbankaccountsid env call = runStripeRequest env deletecustomerscustomerbankaccountsidEndpoint call

getcustomerscustomerbankaccountsidEndpoint :: StripeEndpoint
getcustomerscustomerbankaccountsidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerBankAccountsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/bank_accounts/{id}"
  , endpointTable = "stripe_get_customers_customer_bank_accounts_id"
  }

-- | Retrieve a bank account
getcustomerscustomerbankaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomerbankaccountsid env call = runStripeRequest env getcustomerscustomerbankaccountsidEndpoint call

postcustomerscustomerbankaccountsidEndpoint :: StripeEndpoint
postcustomerscustomerbankaccountsidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerBankAccountsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/bank_accounts/{id}"
  , endpointTable = "stripe_post_customers_customer_bank_accounts_id"
  }

-- | Update a card
postcustomerscustomerbankaccountsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomerbankaccountsid env call = runStripeRequest env postcustomerscustomerbankaccountsidEndpoint call

postcustomerscustomerbankaccountsidverifyEndpoint :: StripeEndpoint
postcustomerscustomerbankaccountsidverifyEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerBankAccountsIdVerify"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/bank_accounts/{id}/verify"
  , endpointTable = "stripe_post_customers_customer_bank_accounts_id_verify"
  }

-- | Verify a bank account
postcustomerscustomerbankaccountsidverify :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomerbankaccountsidverify env call = runStripeRequest env postcustomerscustomerbankaccountsidverifyEndpoint call

getcustomerscustomercardsEndpoint :: StripeEndpoint
getcustomerscustomercardsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerCards"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/cards"
  , endpointTable = "stripe_get_customers_customer_cards"
  }

-- | List all cards
getcustomerscustomercards :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomercards env call = runStripeRequest env getcustomerscustomercardsEndpoint call

postcustomerscustomercardsEndpoint :: StripeEndpoint
postcustomerscustomercardsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerCards"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/cards"
  , endpointTable = "stripe_post_customers_customer_cards"
  }

-- | Create a card
postcustomerscustomercards :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomercards env call = runStripeRequest env postcustomerscustomercardsEndpoint call

deletecustomerscustomercardsidEndpoint :: StripeEndpoint
deletecustomerscustomercardsidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "DeleteCustomersCustomerCardsId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/customers/{customer}/cards/{id}"
  , endpointTable = "stripe_delete_customers_customer_cards_id"
  }

-- | Delete a customer source
deletecustomerscustomercardsid :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecustomerscustomercardsid env call = runStripeRequest env deletecustomerscustomercardsidEndpoint call

getcustomerscustomercardsidEndpoint :: StripeEndpoint
getcustomerscustomercardsidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerCardsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/cards/{id}"
  , endpointTable = "stripe_get_customers_customer_cards_id"
  }

-- | Retrieve a card
getcustomerscustomercardsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomercardsid env call = runStripeRequest env getcustomerscustomercardsidEndpoint call

postcustomerscustomercardsidEndpoint :: StripeEndpoint
postcustomerscustomercardsidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerCardsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/cards/{id}"
  , endpointTable = "stripe_post_customers_customer_cards_id"
  }

-- | Update a card
postcustomerscustomercardsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomercardsid env call = runStripeRequest env postcustomerscustomercardsidEndpoint call

getcustomerscustomercashbalanceEndpoint :: StripeEndpoint
getcustomerscustomercashbalanceEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerCashBalance"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/cash_balance"
  , endpointTable = "stripe_get_customers_customer_cash_balance"
  }

-- | Retrieve a cash balance
getcustomerscustomercashbalance :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomercashbalance env call = runStripeRequest env getcustomerscustomercashbalanceEndpoint call

postcustomerscustomercashbalanceEndpoint :: StripeEndpoint
postcustomerscustomercashbalanceEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerCashBalance"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/cash_balance"
  , endpointTable = "stripe_post_customers_customer_cash_balance"
  }

-- | Update a cash balance's settings
postcustomerscustomercashbalance :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomercashbalance env call = runStripeRequest env postcustomerscustomercashbalanceEndpoint call

getcustomerscustomercashbalancetransactionsEndpoint :: StripeEndpoint
getcustomerscustomercashbalancetransactionsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerCashBalanceTransactions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/cash_balance_transactions"
  , endpointTable = "stripe_get_customers_customer_cash_balance_transactions"
  }

-- | List cash balance transactions
getcustomerscustomercashbalancetransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomercashbalancetransactions env call = runStripeRequest env getcustomerscustomercashbalancetransactionsEndpoint call

getcustomerscustomercashbalancetransactionstransactionEndpoint :: StripeEndpoint
getcustomerscustomercashbalancetransactionstransactionEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerCashBalanceTransactionsTransaction"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/cash_balance_transactions/{transaction}"
  , endpointTable = "stripe_get_customers_customer_cash_balance_transactions_transaction"
  }

-- | Retrieve a cash balance transaction
getcustomerscustomercashbalancetransactionstransaction :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomercashbalancetransactionstransaction env call = runStripeRequest env getcustomerscustomercashbalancetransactionstransactionEndpoint call

deletecustomerscustomerdiscountEndpoint :: StripeEndpoint
deletecustomerscustomerdiscountEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "DeleteCustomersCustomerDiscount"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/customers/{customer}/discount"
  , endpointTable = "stripe_delete_customers_customer_discount"
  }

-- | Delete a customer discount
deletecustomerscustomerdiscount :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecustomerscustomerdiscount env call = runStripeRequest env deletecustomerscustomerdiscountEndpoint call

getcustomerscustomerdiscountEndpoint :: StripeEndpoint
getcustomerscustomerdiscountEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerDiscount"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/discount"
  , endpointTable = "stripe_get_customers_customer_discount"
  }

getcustomerscustomerdiscount :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomerdiscount env call = runStripeRequest env getcustomerscustomerdiscountEndpoint call

postcustomerscustomerfundinginstructionsEndpoint :: StripeEndpoint
postcustomerscustomerfundinginstructionsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerFundingInstructions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/funding_instructions"
  , endpointTable = "stripe_post_customers_customer_funding_instructions"
  }

-- | Create or retrieve funding instructions for a customer cash balance
postcustomerscustomerfundinginstructions :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomerfundinginstructions env call = runStripeRequest env postcustomerscustomerfundinginstructionsEndpoint call

getcustomerscustomerpaymentmethodsEndpoint :: StripeEndpoint
getcustomerscustomerpaymentmethodsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerPaymentMethods"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/payment_methods"
  , endpointTable = "stripe_get_customers_customer_payment_methods"
  }

-- | List a Customer's PaymentMethods
getcustomerscustomerpaymentmethods :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomerpaymentmethods env call = runStripeRequest env getcustomerscustomerpaymentmethodsEndpoint call

getcustomerscustomerpaymentmethodspaymentmethodEndpoint :: StripeEndpoint
getcustomerscustomerpaymentmethodspaymentmethodEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerPaymentMethodsPaymentMethod"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/payment_methods/{payment_method}"
  , endpointTable = "stripe_get_customers_customer_payment_methods_payment_method"
  }

-- | Retrieve a Customer's PaymentMethod
getcustomerscustomerpaymentmethodspaymentmethod :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomerpaymentmethodspaymentmethod env call = runStripeRequest env getcustomerscustomerpaymentmethodspaymentmethodEndpoint call

getcustomerscustomersourcesEndpoint :: StripeEndpoint
getcustomerscustomersourcesEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerSources"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/sources"
  , endpointTable = "stripe_get_customers_customer_sources"
  }

getcustomerscustomersources :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomersources env call = runStripeRequest env getcustomerscustomersourcesEndpoint call

postcustomerscustomersourcesEndpoint :: StripeEndpoint
postcustomerscustomersourcesEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerSources"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/sources"
  , endpointTable = "stripe_post_customers_customer_sources"
  }

-- | Create a card
postcustomerscustomersources :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomersources env call = runStripeRequest env postcustomerscustomersourcesEndpoint call

deletecustomerscustomersourcesidEndpoint :: StripeEndpoint
deletecustomerscustomersourcesidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "DeleteCustomersCustomerSourcesId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/customers/{customer}/sources/{id}"
  , endpointTable = "stripe_delete_customers_customer_sources_id"
  }

-- | Delete a customer source
deletecustomerscustomersourcesid :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecustomerscustomersourcesid env call = runStripeRequest env deletecustomerscustomersourcesidEndpoint call

getcustomerscustomersourcesidEndpoint :: StripeEndpoint
getcustomerscustomersourcesidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerSourcesId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/sources/{id}"
  , endpointTable = "stripe_get_customers_customer_sources_id"
  }

getcustomerscustomersourcesid :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomersourcesid env call = runStripeRequest env getcustomerscustomersourcesidEndpoint call

postcustomerscustomersourcesidEndpoint :: StripeEndpoint
postcustomerscustomersourcesidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerSourcesId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/sources/{id}"
  , endpointTable = "stripe_post_customers_customer_sources_id"
  }

-- | Update a card
postcustomerscustomersourcesid :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomersourcesid env call = runStripeRequest env postcustomerscustomersourcesidEndpoint call

postcustomerscustomersourcesidverifyEndpoint :: StripeEndpoint
postcustomerscustomersourcesidverifyEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerSourcesIdVerify"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/sources/{id}/verify"
  , endpointTable = "stripe_post_customers_customer_sources_id_verify"
  }

-- | Verify a bank account
postcustomerscustomersourcesidverify :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomersourcesidverify env call = runStripeRequest env postcustomerscustomersourcesidverifyEndpoint call

getcustomerscustomersubscriptionsEndpoint :: StripeEndpoint
getcustomerscustomersubscriptionsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerSubscriptions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/subscriptions"
  , endpointTable = "stripe_get_customers_customer_subscriptions"
  }

-- | List active subscriptions
getcustomerscustomersubscriptions :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomersubscriptions env call = runStripeRequest env getcustomerscustomersubscriptionsEndpoint call

postcustomerscustomersubscriptionsEndpoint :: StripeEndpoint
postcustomerscustomersubscriptionsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerSubscriptions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/subscriptions"
  , endpointTable = "stripe_post_customers_customer_subscriptions"
  }

-- | Create a subscription
postcustomerscustomersubscriptions :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomersubscriptions env call = runStripeRequest env postcustomerscustomersubscriptionsEndpoint call

deletecustomerscustomersubscriptionssubscriptionexposedidEndpoint :: StripeEndpoint
deletecustomerscustomersubscriptionssubscriptionexposedidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "DeleteCustomersCustomerSubscriptionsSubscriptionExposedId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/customers/{customer}/subscriptions/{subscription_exposed_id}"
  , endpointTable = "stripe_delete_customers_customer_subscriptions_subscription_exposed"
  }

-- | Cancel a subscription
deletecustomerscustomersubscriptionssubscriptionexposedid :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecustomerscustomersubscriptionssubscriptionexposedid env call = runStripeRequest env deletecustomerscustomersubscriptionssubscriptionexposedidEndpoint call

getcustomerscustomersubscriptionssubscriptionexposedidEndpoint :: StripeEndpoint
getcustomerscustomersubscriptionssubscriptionexposedidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerSubscriptionsSubscriptionExposedId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/subscriptions/{subscription_exposed_id}"
  , endpointTable = "stripe_get_customers_customer_subscriptions_subscription_exposed_id"
  }

-- | Retrieve a subscription
getcustomerscustomersubscriptionssubscriptionexposedid :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomersubscriptionssubscriptionexposedid env call = runStripeRequest env getcustomerscustomersubscriptionssubscriptionexposedidEndpoint call

postcustomerscustomersubscriptionssubscriptionexposedidEndpoint :: StripeEndpoint
postcustomerscustomersubscriptionssubscriptionexposedidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerSubscriptionsSubscriptionExposedId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/subscriptions/{subscription_exposed_id}"
  , endpointTable = "stripe_post_customers_customer_subscriptions_subscription_exposed_i"
  }

-- | Update a subscription on a customer
postcustomerscustomersubscriptionssubscriptionexposedid :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomersubscriptionssubscriptionexposedid env call = runStripeRequest env postcustomerscustomersubscriptionssubscriptionexposedidEndpoint call

deletecustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint :: StripeEndpoint
deletecustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "DeleteCustomersCustomerSubscriptionsSubscriptionExposedIdDiscount"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/customers/{customer}/subscriptions/{subscription_exposed_id}/discount"
  , endpointTable = "stripe_delete_customers_customer_subscriptions_subscrip_2"
  }

-- | Delete a customer discount
deletecustomerscustomersubscriptionssubscriptionexposediddiscount :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecustomerscustomersubscriptionssubscriptionexposediddiscount env call = runStripeRequest env deletecustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint call

getcustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint :: StripeEndpoint
getcustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerSubscriptionsSubscriptionExposedIdDiscount"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/subscriptions/{subscription_exposed_id}/discount"
  , endpointTable = "stripe_get_customers_customer_subscriptions_subscriptio_2"
  }

getcustomerscustomersubscriptionssubscriptionexposediddiscount :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomersubscriptionssubscriptionexposediddiscount env call = runStripeRequest env getcustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint call

getcustomerscustomertaxidsEndpoint :: StripeEndpoint
getcustomerscustomertaxidsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerTaxIds"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/tax_ids"
  , endpointTable = "stripe_get_customers_customer_tax_ids"
  }

-- | List all Customer tax IDs
getcustomerscustomertaxids :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomertaxids env call = runStripeRequest env getcustomerscustomertaxidsEndpoint call

postcustomerscustomertaxidsEndpoint :: StripeEndpoint
postcustomerscustomertaxidsEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "PostCustomersCustomerTaxIds"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customers/{customer}/tax_ids"
  , endpointTable = "stripe_post_customers_customer_tax_ids"
  }

-- | Create a Customer tax ID
postcustomerscustomertaxids :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomerscustomertaxids env call = runStripeRequest env postcustomerscustomertaxidsEndpoint call

deletecustomerscustomertaxidsidEndpoint :: StripeEndpoint
deletecustomerscustomertaxidsidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "DeleteCustomersCustomerTaxIdsId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/customers/{customer}/tax_ids/{id}"
  , endpointTable = "stripe_delete_customers_customer_tax_ids_id"
  }

-- | Delete a Customer tax ID
deletecustomerscustomertaxidsid :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecustomerscustomertaxidsid env call = runStripeRequest env deletecustomerscustomertaxidsidEndpoint call

getcustomerscustomertaxidsidEndpoint :: StripeEndpoint
getcustomerscustomertaxidsidEndpoint = StripeEndpoint
  { endpointResource = "customers"
  , endpointName = "GetCustomersCustomerTaxIdsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/customers/{customer}/tax_ids/{id}"
  , endpointTable = "stripe_get_customers_customer_tax_ids_id"
  }

-- | Retrieve a Customer tax ID
getcustomerscustomertaxidsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getcustomerscustomertaxidsid env call = runStripeRequest env getcustomerscustomertaxidsidEndpoint call

customersEndpoints :: [StripeEndpoint]
customersEndpoints =
  [ getcustomersEndpoint
  , postcustomersEndpoint
  , getcustomerssearchEndpoint
  , deletecustomerscustomerEndpoint
  , getcustomerscustomerEndpoint
  , postcustomerscustomerEndpoint
  , getcustomerscustomerbalancetransactionsEndpoint
  , postcustomerscustomerbalancetransactionsEndpoint
  , getcustomerscustomerbalancetransactionstransactionEndpoint
  , postcustomerscustomerbalancetransactionstransactionEndpoint
  , getcustomerscustomerbankaccountsEndpoint
  , postcustomerscustomerbankaccountsEndpoint
  , deletecustomerscustomerbankaccountsidEndpoint
  , getcustomerscustomerbankaccountsidEndpoint
  , postcustomerscustomerbankaccountsidEndpoint
  , postcustomerscustomerbankaccountsidverifyEndpoint
  , getcustomerscustomercardsEndpoint
  , postcustomerscustomercardsEndpoint
  , deletecustomerscustomercardsidEndpoint
  , getcustomerscustomercardsidEndpoint
  , postcustomerscustomercardsidEndpoint
  , getcustomerscustomercashbalanceEndpoint
  , postcustomerscustomercashbalanceEndpoint
  , getcustomerscustomercashbalancetransactionsEndpoint
  , getcustomerscustomercashbalancetransactionstransactionEndpoint
  , deletecustomerscustomerdiscountEndpoint
  , getcustomerscustomerdiscountEndpoint
  , postcustomerscustomerfundinginstructionsEndpoint
  , getcustomerscustomerpaymentmethodsEndpoint
  , getcustomerscustomerpaymentmethodspaymentmethodEndpoint
  , getcustomerscustomersourcesEndpoint
  , postcustomerscustomersourcesEndpoint
  , deletecustomerscustomersourcesidEndpoint
  , getcustomerscustomersourcesidEndpoint
  , postcustomerscustomersourcesidEndpoint
  , postcustomerscustomersourcesidverifyEndpoint
  , getcustomerscustomersubscriptionsEndpoint
  , postcustomerscustomersubscriptionsEndpoint
  , deletecustomerscustomersubscriptionssubscriptionexposedidEndpoint
  , getcustomerscustomersubscriptionssubscriptionexposedidEndpoint
  , postcustomerscustomersubscriptionssubscriptionexposedidEndpoint
  , deletecustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint
  , getcustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint
  , getcustomerscustomertaxidsEndpoint
  , postcustomerscustomertaxidsEndpoint
  , deletecustomerscustomertaxidsidEndpoint
  , getcustomerscustomertaxidsidEndpoint
  ]

customersEndpointMap :: [(Text, StripeEndpoint)]
customersEndpointMap =
  [ ("GetCustomers", getcustomersEndpoint)
  , ("PostCustomers", postcustomersEndpoint)
  , ("GetCustomersSearch", getcustomerssearchEndpoint)
  , ("DeleteCustomersCustomer", deletecustomerscustomerEndpoint)
  , ("GetCustomersCustomer", getcustomerscustomerEndpoint)
  , ("PostCustomersCustomer", postcustomerscustomerEndpoint)
  , ("GetCustomersCustomerBalanceTransactions", getcustomerscustomerbalancetransactionsEndpoint)
  , ("PostCustomersCustomerBalanceTransactions", postcustomerscustomerbalancetransactionsEndpoint)
  , ("GetCustomersCustomerBalanceTransactionsTransaction", getcustomerscustomerbalancetransactionstransactionEndpoint)
  , ("PostCustomersCustomerBalanceTransactionsTransaction", postcustomerscustomerbalancetransactionstransactionEndpoint)
  , ("GetCustomersCustomerBankAccounts", getcustomerscustomerbankaccountsEndpoint)
  , ("PostCustomersCustomerBankAccounts", postcustomerscustomerbankaccountsEndpoint)
  , ("DeleteCustomersCustomerBankAccountsId", deletecustomerscustomerbankaccountsidEndpoint)
  , ("GetCustomersCustomerBankAccountsId", getcustomerscustomerbankaccountsidEndpoint)
  , ("PostCustomersCustomerBankAccountsId", postcustomerscustomerbankaccountsidEndpoint)
  , ("PostCustomersCustomerBankAccountsIdVerify", postcustomerscustomerbankaccountsidverifyEndpoint)
  , ("GetCustomersCustomerCards", getcustomerscustomercardsEndpoint)
  , ("PostCustomersCustomerCards", postcustomerscustomercardsEndpoint)
  , ("DeleteCustomersCustomerCardsId", deletecustomerscustomercardsidEndpoint)
  , ("GetCustomersCustomerCardsId", getcustomerscustomercardsidEndpoint)
  , ("PostCustomersCustomerCardsId", postcustomerscustomercardsidEndpoint)
  , ("GetCustomersCustomerCashBalance", getcustomerscustomercashbalanceEndpoint)
  , ("PostCustomersCustomerCashBalance", postcustomerscustomercashbalanceEndpoint)
  , ("GetCustomersCustomerCashBalanceTransactions", getcustomerscustomercashbalancetransactionsEndpoint)
  , ("GetCustomersCustomerCashBalanceTransactionsTransaction", getcustomerscustomercashbalancetransactionstransactionEndpoint)
  , ("DeleteCustomersCustomerDiscount", deletecustomerscustomerdiscountEndpoint)
  , ("GetCustomersCustomerDiscount", getcustomerscustomerdiscountEndpoint)
  , ("PostCustomersCustomerFundingInstructions", postcustomerscustomerfundinginstructionsEndpoint)
  , ("GetCustomersCustomerPaymentMethods", getcustomerscustomerpaymentmethodsEndpoint)
  , ("GetCustomersCustomerPaymentMethodsPaymentMethod", getcustomerscustomerpaymentmethodspaymentmethodEndpoint)
  , ("GetCustomersCustomerSources", getcustomerscustomersourcesEndpoint)
  , ("PostCustomersCustomerSources", postcustomerscustomersourcesEndpoint)
  , ("DeleteCustomersCustomerSourcesId", deletecustomerscustomersourcesidEndpoint)
  , ("GetCustomersCustomerSourcesId", getcustomerscustomersourcesidEndpoint)
  , ("PostCustomersCustomerSourcesId", postcustomerscustomersourcesidEndpoint)
  , ("PostCustomersCustomerSourcesIdVerify", postcustomerscustomersourcesidverifyEndpoint)
  , ("GetCustomersCustomerSubscriptions", getcustomerscustomersubscriptionsEndpoint)
  , ("PostCustomersCustomerSubscriptions", postcustomerscustomersubscriptionsEndpoint)
  , ("DeleteCustomersCustomerSubscriptionsSubscriptionExposedId", deletecustomerscustomersubscriptionssubscriptionexposedidEndpoint)
  , ("GetCustomersCustomerSubscriptionsSubscriptionExposedId", getcustomerscustomersubscriptionssubscriptionexposedidEndpoint)
  , ("PostCustomersCustomerSubscriptionsSubscriptionExposedId", postcustomerscustomersubscriptionssubscriptionexposedidEndpoint)
  , ("DeleteCustomersCustomerSubscriptionsSubscriptionExposedIdDiscount", deletecustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint)
  , ("GetCustomersCustomerSubscriptionsSubscriptionExposedIdDiscount", getcustomerscustomersubscriptionssubscriptionexposediddiscountEndpoint)
  , ("GetCustomersCustomerTaxIds", getcustomerscustomertaxidsEndpoint)
  , ("PostCustomersCustomerTaxIds", postcustomerscustomertaxidsEndpoint)
  , ("DeleteCustomersCustomerTaxIdsId", deletecustomerscustomertaxidsidEndpoint)
  , ("GetCustomersCustomerTaxIdsId", getcustomerscustomertaxidsidEndpoint)
  ]
