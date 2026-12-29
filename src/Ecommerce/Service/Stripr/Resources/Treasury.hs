{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Treasury
  ( gettreasurycreditreversals
  , posttreasurycreditreversals
  , gettreasurycreditreversalscreditreversal
  , gettreasurydebitreversals
  , posttreasurydebitreversals
  , gettreasurydebitreversalsdebitreversal
  , gettreasuryfinancialaccounts
  , posttreasuryfinancialaccounts
  , gettreasuryfinancialaccountsfinancialaccount
  , posttreasuryfinancialaccountsfinancialaccount
  , posttreasuryfinancialaccountsfinancialaccountclose
  , gettreasuryfinancialaccountsfinancialaccountfeatures
  , posttreasuryfinancialaccountsfinancialaccountfeatures
  , gettreasuryinboundtransfers
  , posttreasuryinboundtransfers
  , gettreasuryinboundtransfersid
  , posttreasuryinboundtransfersinboundtransfercancel
  , gettreasuryoutboundpayments
  , posttreasuryoutboundpayments
  , gettreasuryoutboundpaymentsid
  , posttreasuryoutboundpaymentsidcancel
  , gettreasuryoutboundtransfers
  , posttreasuryoutboundtransfers
  , gettreasuryoutboundtransfersoutboundtransfer
  , posttreasuryoutboundtransfersoutboundtransfercancel
  , gettreasuryreceivedcredits
  , gettreasuryreceivedcreditsid
  , gettreasuryreceiveddebits
  , gettreasuryreceiveddebitsid
  , gettreasurytransactionentries
  , gettreasurytransactionentriesid
  , gettreasurytransactions
  , gettreasurytransactionsid
  , treasuryEndpoints
  , treasuryEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

gettreasurycreditreversalsEndpoint :: StripeEndpoint
gettreasurycreditreversalsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryCreditReversals"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/credit_reversals"
  , endpointTable = "stripe_get_treasury_credit_reversals"
  }

-- | List all CreditReversals
gettreasurycreditreversals :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasurycreditreversals env call = runStripeRequest env gettreasurycreditreversalsEndpoint call

posttreasurycreditreversalsEndpoint :: StripeEndpoint
posttreasurycreditreversalsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryCreditReversals"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/credit_reversals"
  , endpointTable = "stripe_post_treasury_credit_reversals"
  }

-- | Create a CreditReversal
posttreasurycreditreversals :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasurycreditreversals env call = runStripeRequest env posttreasurycreditreversalsEndpoint call

gettreasurycreditreversalscreditreversalEndpoint :: StripeEndpoint
gettreasurycreditreversalscreditreversalEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryCreditReversalsCreditReversal"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/credit_reversals/{credit_reversal}"
  , endpointTable = "stripe_get_treasury_credit_reversals_credit_reversal"
  }

-- | Retrieve a CreditReversal
gettreasurycreditreversalscreditreversal :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasurycreditreversalscreditreversal env call = runStripeRequest env gettreasurycreditreversalscreditreversalEndpoint call

gettreasurydebitreversalsEndpoint :: StripeEndpoint
gettreasurydebitreversalsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryDebitReversals"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/debit_reversals"
  , endpointTable = "stripe_get_treasury_debit_reversals"
  }

-- | List all DebitReversals
gettreasurydebitreversals :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasurydebitreversals env call = runStripeRequest env gettreasurydebitreversalsEndpoint call

posttreasurydebitreversalsEndpoint :: StripeEndpoint
posttreasurydebitreversalsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryDebitReversals"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/debit_reversals"
  , endpointTable = "stripe_post_treasury_debit_reversals"
  }

-- | Create a DebitReversal
posttreasurydebitreversals :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasurydebitreversals env call = runStripeRequest env posttreasurydebitreversalsEndpoint call

gettreasurydebitreversalsdebitreversalEndpoint :: StripeEndpoint
gettreasurydebitreversalsdebitreversalEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryDebitReversalsDebitReversal"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/debit_reversals/{debit_reversal}"
  , endpointTable = "stripe_get_treasury_debit_reversals_debit_reversal"
  }

-- | Retrieve a DebitReversal
gettreasurydebitreversalsdebitreversal :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasurydebitreversalsdebitreversal env call = runStripeRequest env gettreasurydebitreversalsdebitreversalEndpoint call

gettreasuryfinancialaccountsEndpoint :: StripeEndpoint
gettreasuryfinancialaccountsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryFinancialAccounts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/financial_accounts"
  , endpointTable = "stripe_get_treasury_financial_accounts"
  }

-- | List all FinancialAccounts
gettreasuryfinancialaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryfinancialaccounts env call = runStripeRequest env gettreasuryfinancialaccountsEndpoint call

posttreasuryfinancialaccountsEndpoint :: StripeEndpoint
posttreasuryfinancialaccountsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryFinancialAccounts"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/financial_accounts"
  , endpointTable = "stripe_post_treasury_financial_accounts"
  }

-- | Create a FinancialAccount
posttreasuryfinancialaccounts :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryfinancialaccounts env call = runStripeRequest env posttreasuryfinancialaccountsEndpoint call

gettreasuryfinancialaccountsfinancialaccountEndpoint :: StripeEndpoint
gettreasuryfinancialaccountsfinancialaccountEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryFinancialAccountsFinancialAccount"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/financial_accounts/{financial_account}"
  , endpointTable = "stripe_get_treasury_financial_accounts_financial_account"
  }

-- | Retrieve a FinancialAccount
gettreasuryfinancialaccountsfinancialaccount :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryfinancialaccountsfinancialaccount env call = runStripeRequest env gettreasuryfinancialaccountsfinancialaccountEndpoint call

posttreasuryfinancialaccountsfinancialaccountEndpoint :: StripeEndpoint
posttreasuryfinancialaccountsfinancialaccountEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryFinancialAccountsFinancialAccount"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/financial_accounts/{financial_account}"
  , endpointTable = "stripe_post_treasury_financial_accounts_financial_account"
  }

-- | Update a FinancialAccount
posttreasuryfinancialaccountsfinancialaccount :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryfinancialaccountsfinancialaccount env call = runStripeRequest env posttreasuryfinancialaccountsfinancialaccountEndpoint call

posttreasuryfinancialaccountsfinancialaccountcloseEndpoint :: StripeEndpoint
posttreasuryfinancialaccountsfinancialaccountcloseEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryFinancialAccountsFinancialAccountClose"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/financial_accounts/{financial_account}/close"
  , endpointTable = "stripe_post_treasury_financial_accounts_financial_account_close"
  }

-- | Close a FinancialAccount
posttreasuryfinancialaccountsfinancialaccountclose :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryfinancialaccountsfinancialaccountclose env call = runStripeRequest env posttreasuryfinancialaccountsfinancialaccountcloseEndpoint call

gettreasuryfinancialaccountsfinancialaccountfeaturesEndpoint :: StripeEndpoint
gettreasuryfinancialaccountsfinancialaccountfeaturesEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryFinancialAccountsFinancialAccountFeatures"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/financial_accounts/{financial_account}/features"
  , endpointTable = "stripe_get_treasury_financial_accounts_financial_account_features"
  }

-- | Retrieve FinancialAccount Features
gettreasuryfinancialaccountsfinancialaccountfeatures :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryfinancialaccountsfinancialaccountfeatures env call = runStripeRequest env gettreasuryfinancialaccountsfinancialaccountfeaturesEndpoint call

posttreasuryfinancialaccountsfinancialaccountfeaturesEndpoint :: StripeEndpoint
posttreasuryfinancialaccountsfinancialaccountfeaturesEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryFinancialAccountsFinancialAccountFeatures"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/financial_accounts/{financial_account}/features"
  , endpointTable = "stripe_post_treasury_financial_accounts_financial_account_features"
  }

-- | Update FinancialAccount Features
posttreasuryfinancialaccountsfinancialaccountfeatures :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryfinancialaccountsfinancialaccountfeatures env call = runStripeRequest env posttreasuryfinancialaccountsfinancialaccountfeaturesEndpoint call

gettreasuryinboundtransfersEndpoint :: StripeEndpoint
gettreasuryinboundtransfersEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryInboundTransfers"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/inbound_transfers"
  , endpointTable = "stripe_get_treasury_inbound_transfers"
  }

-- | List all InboundTransfers
gettreasuryinboundtransfers :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryinboundtransfers env call = runStripeRequest env gettreasuryinboundtransfersEndpoint call

posttreasuryinboundtransfersEndpoint :: StripeEndpoint
posttreasuryinboundtransfersEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryInboundTransfers"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/inbound_transfers"
  , endpointTable = "stripe_post_treasury_inbound_transfers"
  }

-- | Create an InboundTransfer
posttreasuryinboundtransfers :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryinboundtransfers env call = runStripeRequest env posttreasuryinboundtransfersEndpoint call

gettreasuryinboundtransfersidEndpoint :: StripeEndpoint
gettreasuryinboundtransfersidEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryInboundTransfersId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/inbound_transfers/{id}"
  , endpointTable = "stripe_get_treasury_inbound_transfers_id"
  }

-- | Retrieve an InboundTransfer
gettreasuryinboundtransfersid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryinboundtransfersid env call = runStripeRequest env gettreasuryinboundtransfersidEndpoint call

posttreasuryinboundtransfersinboundtransfercancelEndpoint :: StripeEndpoint
posttreasuryinboundtransfersinboundtransfercancelEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryInboundTransfersInboundTransferCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/inbound_transfers/{inbound_transfer}/cancel"
  , endpointTable = "stripe_post_treasury_inbound_transfers_inbound_transfer_cancel"
  }

-- | Cancel an InboundTransfer
posttreasuryinboundtransfersinboundtransfercancel :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryinboundtransfersinboundtransfercancel env call = runStripeRequest env posttreasuryinboundtransfersinboundtransfercancelEndpoint call

gettreasuryoutboundpaymentsEndpoint :: StripeEndpoint
gettreasuryoutboundpaymentsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryOutboundPayments"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/outbound_payments"
  , endpointTable = "stripe_get_treasury_outbound_payments"
  }

-- | List all OutboundPayments
gettreasuryoutboundpayments :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryoutboundpayments env call = runStripeRequest env gettreasuryoutboundpaymentsEndpoint call

posttreasuryoutboundpaymentsEndpoint :: StripeEndpoint
posttreasuryoutboundpaymentsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryOutboundPayments"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/outbound_payments"
  , endpointTable = "stripe_post_treasury_outbound_payments"
  }

-- | Create an OutboundPayment
posttreasuryoutboundpayments :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryoutboundpayments env call = runStripeRequest env posttreasuryoutboundpaymentsEndpoint call

gettreasuryoutboundpaymentsidEndpoint :: StripeEndpoint
gettreasuryoutboundpaymentsidEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryOutboundPaymentsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/outbound_payments/{id}"
  , endpointTable = "stripe_get_treasury_outbound_payments_id"
  }

-- | Retrieve an OutboundPayment
gettreasuryoutboundpaymentsid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryoutboundpaymentsid env call = runStripeRequest env gettreasuryoutboundpaymentsidEndpoint call

posttreasuryoutboundpaymentsidcancelEndpoint :: StripeEndpoint
posttreasuryoutboundpaymentsidcancelEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryOutboundPaymentsIdCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/outbound_payments/{id}/cancel"
  , endpointTable = "stripe_post_treasury_outbound_payments_id_cancel"
  }

-- | Cancel an OutboundPayment
posttreasuryoutboundpaymentsidcancel :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryoutboundpaymentsidcancel env call = runStripeRequest env posttreasuryoutboundpaymentsidcancelEndpoint call

gettreasuryoutboundtransfersEndpoint :: StripeEndpoint
gettreasuryoutboundtransfersEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryOutboundTransfers"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/outbound_transfers"
  , endpointTable = "stripe_get_treasury_outbound_transfers"
  }

-- | List all OutboundTransfers
gettreasuryoutboundtransfers :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryoutboundtransfers env call = runStripeRequest env gettreasuryoutboundtransfersEndpoint call

posttreasuryoutboundtransfersEndpoint :: StripeEndpoint
posttreasuryoutboundtransfersEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryOutboundTransfers"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/outbound_transfers"
  , endpointTable = "stripe_post_treasury_outbound_transfers"
  }

-- | Create an OutboundTransfer
posttreasuryoutboundtransfers :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryoutboundtransfers env call = runStripeRequest env posttreasuryoutboundtransfersEndpoint call

gettreasuryoutboundtransfersoutboundtransferEndpoint :: StripeEndpoint
gettreasuryoutboundtransfersoutboundtransferEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryOutboundTransfersOutboundTransfer"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/outbound_transfers/{outbound_transfer}"
  , endpointTable = "stripe_get_treasury_outbound_transfers_outbound_transfer"
  }

-- | Retrieve an OutboundTransfer
gettreasuryoutboundtransfersoutboundtransfer :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryoutboundtransfersoutboundtransfer env call = runStripeRequest env gettreasuryoutboundtransfersoutboundtransferEndpoint call

posttreasuryoutboundtransfersoutboundtransfercancelEndpoint :: StripeEndpoint
posttreasuryoutboundtransfersoutboundtransfercancelEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "PostTreasuryOutboundTransfersOutboundTransferCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/treasury/outbound_transfers/{outbound_transfer}/cancel"
  , endpointTable = "stripe_post_treasury_outbound_transfers_outbound_transfer_cancel"
  }

-- | Cancel an OutboundTransfer
posttreasuryoutboundtransfersoutboundtransfercancel :: AppEnv -> StripeCall -> IO (Either Text Value)
posttreasuryoutboundtransfersoutboundtransfercancel env call = runStripeRequest env posttreasuryoutboundtransfersoutboundtransfercancelEndpoint call

gettreasuryreceivedcreditsEndpoint :: StripeEndpoint
gettreasuryreceivedcreditsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryReceivedCredits"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/received_credits"
  , endpointTable = "stripe_get_treasury_received_credits"
  }

-- | List all ReceivedCredits
gettreasuryreceivedcredits :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryreceivedcredits env call = runStripeRequest env gettreasuryreceivedcreditsEndpoint call

gettreasuryreceivedcreditsidEndpoint :: StripeEndpoint
gettreasuryreceivedcreditsidEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryReceivedCreditsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/received_credits/{id}"
  , endpointTable = "stripe_get_treasury_received_credits_id"
  }

-- | Retrieve a ReceivedCredit
gettreasuryreceivedcreditsid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryreceivedcreditsid env call = runStripeRequest env gettreasuryreceivedcreditsidEndpoint call

gettreasuryreceiveddebitsEndpoint :: StripeEndpoint
gettreasuryreceiveddebitsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryReceivedDebits"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/received_debits"
  , endpointTable = "stripe_get_treasury_received_debits"
  }

-- | List all ReceivedDebits
gettreasuryreceiveddebits :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryreceiveddebits env call = runStripeRequest env gettreasuryreceiveddebitsEndpoint call

gettreasuryreceiveddebitsidEndpoint :: StripeEndpoint
gettreasuryreceiveddebitsidEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryReceivedDebitsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/received_debits/{id}"
  , endpointTable = "stripe_get_treasury_received_debits_id"
  }

-- | Retrieve a ReceivedDebit
gettreasuryreceiveddebitsid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasuryreceiveddebitsid env call = runStripeRequest env gettreasuryreceiveddebitsidEndpoint call

gettreasurytransactionentriesEndpoint :: StripeEndpoint
gettreasurytransactionentriesEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryTransactionEntries"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/transaction_entries"
  , endpointTable = "stripe_get_treasury_transaction_entries"
  }

-- | List all TransactionEntries
gettreasurytransactionentries :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasurytransactionentries env call = runStripeRequest env gettreasurytransactionentriesEndpoint call

gettreasurytransactionentriesidEndpoint :: StripeEndpoint
gettreasurytransactionentriesidEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryTransactionEntriesId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/transaction_entries/{id}"
  , endpointTable = "stripe_get_treasury_transaction_entries_id"
  }

-- | Retrieve a TransactionEntry
gettreasurytransactionentriesid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasurytransactionentriesid env call = runStripeRequest env gettreasurytransactionentriesidEndpoint call

gettreasurytransactionsEndpoint :: StripeEndpoint
gettreasurytransactionsEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryTransactions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/transactions"
  , endpointTable = "stripe_get_treasury_transactions"
  }

-- | List all Transactions
gettreasurytransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasurytransactions env call = runStripeRequest env gettreasurytransactionsEndpoint call

gettreasurytransactionsidEndpoint :: StripeEndpoint
gettreasurytransactionsidEndpoint = StripeEndpoint
  { endpointResource = "treasury"
  , endpointName = "GetTreasuryTransactionsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/treasury/transactions/{id}"
  , endpointTable = "stripe_get_treasury_transactions_id"
  }

-- | Retrieve a Transaction
gettreasurytransactionsid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettreasurytransactionsid env call = runStripeRequest env gettreasurytransactionsidEndpoint call

treasuryEndpoints :: [StripeEndpoint]
treasuryEndpoints =
  [ gettreasurycreditreversalsEndpoint
  , posttreasurycreditreversalsEndpoint
  , gettreasurycreditreversalscreditreversalEndpoint
  , gettreasurydebitreversalsEndpoint
  , posttreasurydebitreversalsEndpoint
  , gettreasurydebitreversalsdebitreversalEndpoint
  , gettreasuryfinancialaccountsEndpoint
  , posttreasuryfinancialaccountsEndpoint
  , gettreasuryfinancialaccountsfinancialaccountEndpoint
  , posttreasuryfinancialaccountsfinancialaccountEndpoint
  , posttreasuryfinancialaccountsfinancialaccountcloseEndpoint
  , gettreasuryfinancialaccountsfinancialaccountfeaturesEndpoint
  , posttreasuryfinancialaccountsfinancialaccountfeaturesEndpoint
  , gettreasuryinboundtransfersEndpoint
  , posttreasuryinboundtransfersEndpoint
  , gettreasuryinboundtransfersidEndpoint
  , posttreasuryinboundtransfersinboundtransfercancelEndpoint
  , gettreasuryoutboundpaymentsEndpoint
  , posttreasuryoutboundpaymentsEndpoint
  , gettreasuryoutboundpaymentsidEndpoint
  , posttreasuryoutboundpaymentsidcancelEndpoint
  , gettreasuryoutboundtransfersEndpoint
  , posttreasuryoutboundtransfersEndpoint
  , gettreasuryoutboundtransfersoutboundtransferEndpoint
  , posttreasuryoutboundtransfersoutboundtransfercancelEndpoint
  , gettreasuryreceivedcreditsEndpoint
  , gettreasuryreceivedcreditsidEndpoint
  , gettreasuryreceiveddebitsEndpoint
  , gettreasuryreceiveddebitsidEndpoint
  , gettreasurytransactionentriesEndpoint
  , gettreasurytransactionentriesidEndpoint
  , gettreasurytransactionsEndpoint
  , gettreasurytransactionsidEndpoint
  ]

treasuryEndpointMap :: [(Text, StripeEndpoint)]
treasuryEndpointMap =
  [ ("GetTreasuryCreditReversals", gettreasurycreditreversalsEndpoint)
  , ("PostTreasuryCreditReversals", posttreasurycreditreversalsEndpoint)
  , ("GetTreasuryCreditReversalsCreditReversal", gettreasurycreditreversalscreditreversalEndpoint)
  , ("GetTreasuryDebitReversals", gettreasurydebitreversalsEndpoint)
  , ("PostTreasuryDebitReversals", posttreasurydebitreversalsEndpoint)
  , ("GetTreasuryDebitReversalsDebitReversal", gettreasurydebitreversalsdebitreversalEndpoint)
  , ("GetTreasuryFinancialAccounts", gettreasuryfinancialaccountsEndpoint)
  , ("PostTreasuryFinancialAccounts", posttreasuryfinancialaccountsEndpoint)
  , ("GetTreasuryFinancialAccountsFinancialAccount", gettreasuryfinancialaccountsfinancialaccountEndpoint)
  , ("PostTreasuryFinancialAccountsFinancialAccount", posttreasuryfinancialaccountsfinancialaccountEndpoint)
  , ("PostTreasuryFinancialAccountsFinancialAccountClose", posttreasuryfinancialaccountsfinancialaccountcloseEndpoint)
  , ("GetTreasuryFinancialAccountsFinancialAccountFeatures", gettreasuryfinancialaccountsfinancialaccountfeaturesEndpoint)
  , ("PostTreasuryFinancialAccountsFinancialAccountFeatures", posttreasuryfinancialaccountsfinancialaccountfeaturesEndpoint)
  , ("GetTreasuryInboundTransfers", gettreasuryinboundtransfersEndpoint)
  , ("PostTreasuryInboundTransfers", posttreasuryinboundtransfersEndpoint)
  , ("GetTreasuryInboundTransfersId", gettreasuryinboundtransfersidEndpoint)
  , ("PostTreasuryInboundTransfersInboundTransferCancel", posttreasuryinboundtransfersinboundtransfercancelEndpoint)
  , ("GetTreasuryOutboundPayments", gettreasuryoutboundpaymentsEndpoint)
  , ("PostTreasuryOutboundPayments", posttreasuryoutboundpaymentsEndpoint)
  , ("GetTreasuryOutboundPaymentsId", gettreasuryoutboundpaymentsidEndpoint)
  , ("PostTreasuryOutboundPaymentsIdCancel", posttreasuryoutboundpaymentsidcancelEndpoint)
  , ("GetTreasuryOutboundTransfers", gettreasuryoutboundtransfersEndpoint)
  , ("PostTreasuryOutboundTransfers", posttreasuryoutboundtransfersEndpoint)
  , ("GetTreasuryOutboundTransfersOutboundTransfer", gettreasuryoutboundtransfersoutboundtransferEndpoint)
  , ("PostTreasuryOutboundTransfersOutboundTransferCancel", posttreasuryoutboundtransfersoutboundtransfercancelEndpoint)
  , ("GetTreasuryReceivedCredits", gettreasuryreceivedcreditsEndpoint)
  , ("GetTreasuryReceivedCreditsId", gettreasuryreceivedcreditsidEndpoint)
  , ("GetTreasuryReceivedDebits", gettreasuryreceiveddebitsEndpoint)
  , ("GetTreasuryReceivedDebitsId", gettreasuryreceiveddebitsidEndpoint)
  , ("GetTreasuryTransactionEntries", gettreasurytransactionentriesEndpoint)
  , ("GetTreasuryTransactionEntriesId", gettreasurytransactionentriesidEndpoint)
  , ("GetTreasuryTransactions", gettreasurytransactionsEndpoint)
  , ("GetTreasuryTransactionsId", gettreasurytransactionsidEndpoint)
  ]
