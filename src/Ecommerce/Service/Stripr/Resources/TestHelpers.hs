{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.TestHelpers
  ( posttesthelpersconfirmationtokens
  , posttesthelperscustomerscustomerfundcashbalance
  , posttesthelpersissuingauthorizations
  , posttesthelpersissuingauthorizationsauthorizationcapture
  , posttesthelpersissuingauthorizationsauthorizationexpire
  , posttesthelpersissuingauthorizationsauthorizationfinalizeamount
  , posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespond
  , posttesthelpersissuingauthorizationsauthorizationincrement
  , posttesthelpersissuingauthorizationsauthorizationreverse
  , posttesthelpersissuingcardscardshippingdeliver
  , posttesthelpersissuingcardscardshippingfail
  , posttesthelpersissuingcardscardshippingreturn
  , posttesthelpersissuingcardscardshippingship
  , posttesthelpersissuingcardscardshippingsubmit
  , posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivate
  , posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivate
  , posttesthelpersissuingpersonalizationdesignspersonalizationdesignreject
  , posttesthelpersissuingsettlements
  , posttesthelpersissuingsettlementssettlementcomplete
  , posttesthelpersissuingtransactionscreateforcecapture
  , posttesthelpersissuingtransactionscreateunlinkedrefund
  , posttesthelpersissuingtransactionstransactionrefund
  , posttesthelpersrefundsrefundexpire
  , posttesthelpersterminalreadersreaderpresentpaymentmethod
  , posttesthelpersterminalreadersreadersucceedinputcollection
  , posttesthelpersterminalreadersreadertimeoutinputcollection
  , gettesthelperstestclocks
  , posttesthelperstestclocks
  , deletetesthelperstestclockstestclock
  , gettesthelperstestclockstestclock
  , posttesthelperstestclockstestclockadvance
  , posttesthelperstreasuryinboundtransfersidfail
  , posttesthelperstreasuryinboundtransfersidreturn
  , posttesthelperstreasuryinboundtransfersidsucceed
  , posttesthelperstreasuryoutboundpaymentsid
  , posttesthelperstreasuryoutboundpaymentsidfail
  , posttesthelperstreasuryoutboundpaymentsidpost
  , posttesthelperstreasuryoutboundpaymentsidreturn
  , posttesthelperstreasuryoutboundtransfersoutboundtransfer
  , posttesthelperstreasuryoutboundtransfersoutboundtransferfail
  , posttesthelperstreasuryoutboundtransfersoutboundtransferpost
  , posttesthelperstreasuryoutboundtransfersoutboundtransferreturn
  , posttesthelperstreasuryreceivedcredits
  , posttesthelperstreasuryreceiveddebits
  , testHelpersEndpoints
  , testHelpersEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

posttesthelpersconfirmationtokensEndpoint :: StripeEndpoint
posttesthelpersconfirmationtokensEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersConfirmationTokens"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/confirmation_tokens"
  , endpointTable = "stripe_post_test_helpers_confirmation_tokens"
  }

-- | Create a test Confirmation Token
posttesthelpersconfirmationtokens :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersconfirmationtokens env call = runStripeRequest env posttesthelpersconfirmationtokensEndpoint call

posttesthelperscustomerscustomerfundcashbalanceEndpoint :: StripeEndpoint
posttesthelperscustomerscustomerfundcashbalanceEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersCustomersCustomerFundCashBalance"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/customers/{customer}/fund_cash_balance"
  , endpointTable = "stripe_post_test_helpers_customers_customer_fund_cash_balance"
  }

-- | Fund a test mode cash balance
posttesthelperscustomerscustomerfundcashbalance :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperscustomerscustomerfundcashbalance env call = runStripeRequest env posttesthelperscustomerscustomerfundcashbalanceEndpoint call

posttesthelpersissuingauthorizationsEndpoint :: StripeEndpoint
posttesthelpersissuingauthorizationsEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingAuthorizations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/authorizations"
  , endpointTable = "stripe_post_test_helpers_issuing_authorizations"
  }

-- | Create a test-mode authorization
posttesthelpersissuingauthorizations :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingauthorizations env call = runStripeRequest env posttesthelpersissuingauthorizationsEndpoint call

posttesthelpersissuingauthorizationsauthorizationcaptureEndpoint :: StripeEndpoint
posttesthelpersissuingauthorizationsauthorizationcaptureEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingAuthorizationsAuthorizationCapture"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/authorizations/{authorization}/capture"
  , endpointTable = "stripe_post_test_helpers_issuing_authorizations_authorization_captu"
  }

-- | Capture a test-mode authorization
posttesthelpersissuingauthorizationsauthorizationcapture :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingauthorizationsauthorizationcapture env call = runStripeRequest env posttesthelpersissuingauthorizationsauthorizationcaptureEndpoint call

posttesthelpersissuingauthorizationsauthorizationexpireEndpoint :: StripeEndpoint
posttesthelpersissuingauthorizationsauthorizationexpireEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingAuthorizationsAuthorizationExpire"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/authorizations/{authorization}/expire"
  , endpointTable = "stripe_post_test_helpers_issuing_authorizations_authorization_expir"
  }

-- | Expire a test-mode authorization
posttesthelpersissuingauthorizationsauthorizationexpire :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingauthorizationsauthorizationexpire env call = runStripeRequest env posttesthelpersissuingauthorizationsauthorizationexpireEndpoint call

posttesthelpersissuingauthorizationsauthorizationfinalizeamountEndpoint :: StripeEndpoint
posttesthelpersissuingauthorizationsauthorizationfinalizeamountEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingAuthorizationsAuthorizationFinalizeAmount"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/authorizations/{authorization}/finalize_amount"
  , endpointTable = "stripe_post_test_helpers_issuing_authorizations_authorization_final"
  }

-- | Finalize a test-mode authorization's amount
posttesthelpersissuingauthorizationsauthorizationfinalizeamount :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingauthorizationsauthorizationfinalizeamount env call = runStripeRequest env posttesthelpersissuingauthorizationsauthorizationfinalizeamountEndpoint call

posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespondEndpoint :: StripeEndpoint
posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespondEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingAuthorizationsAuthorizationFraudChallengesRespond"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/authorizations/{authorization}/fraud_challenges/respond"
  , endpointTable = "stripe_post_test_helpers_issuing_authorizations_authorization_fraud"
  }

-- | Respond to fraud challenge
posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespond :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespond env call = runStripeRequest env posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespondEndpoint call

posttesthelpersissuingauthorizationsauthorizationincrementEndpoint :: StripeEndpoint
posttesthelpersissuingauthorizationsauthorizationincrementEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingAuthorizationsAuthorizationIncrement"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/authorizations/{authorization}/increment"
  , endpointTable = "stripe_post_test_helpers_issuing_authorizations_authorization_incre"
  }

-- | Increment a test-mode authorization
posttesthelpersissuingauthorizationsauthorizationincrement :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingauthorizationsauthorizationincrement env call = runStripeRequest env posttesthelpersissuingauthorizationsauthorizationincrementEndpoint call

posttesthelpersissuingauthorizationsauthorizationreverseEndpoint :: StripeEndpoint
posttesthelpersissuingauthorizationsauthorizationreverseEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingAuthorizationsAuthorizationReverse"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/authorizations/{authorization}/reverse"
  , endpointTable = "stripe_post_test_helpers_issuing_authorizations_authorization_rever"
  }

-- | Reverse a test-mode authorization
posttesthelpersissuingauthorizationsauthorizationreverse :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingauthorizationsauthorizationreverse env call = runStripeRequest env posttesthelpersissuingauthorizationsauthorizationreverseEndpoint call

posttesthelpersissuingcardscardshippingdeliverEndpoint :: StripeEndpoint
posttesthelpersissuingcardscardshippingdeliverEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingCardsCardShippingDeliver"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/cards/{card}/shipping/deliver"
  , endpointTable = "stripe_post_test_helpers_issuing_cards_card_shipping_deliver"
  }

-- | Deliver a testmode card
posttesthelpersissuingcardscardshippingdeliver :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingcardscardshippingdeliver env call = runStripeRequest env posttesthelpersissuingcardscardshippingdeliverEndpoint call

posttesthelpersissuingcardscardshippingfailEndpoint :: StripeEndpoint
posttesthelpersissuingcardscardshippingfailEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingCardsCardShippingFail"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/cards/{card}/shipping/fail"
  , endpointTable = "stripe_post_test_helpers_issuing_cards_card_shipping_fail"
  }

-- | Fail a testmode card
posttesthelpersissuingcardscardshippingfail :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingcardscardshippingfail env call = runStripeRequest env posttesthelpersissuingcardscardshippingfailEndpoint call

posttesthelpersissuingcardscardshippingreturnEndpoint :: StripeEndpoint
posttesthelpersissuingcardscardshippingreturnEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingCardsCardShippingReturn"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/cards/{card}/shipping/return"
  , endpointTable = "stripe_post_test_helpers_issuing_cards_card_shipping_return"
  }

-- | Return a testmode card
posttesthelpersissuingcardscardshippingreturn :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingcardscardshippingreturn env call = runStripeRequest env posttesthelpersissuingcardscardshippingreturnEndpoint call

posttesthelpersissuingcardscardshippingshipEndpoint :: StripeEndpoint
posttesthelpersissuingcardscardshippingshipEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingCardsCardShippingShip"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/cards/{card}/shipping/ship"
  , endpointTable = "stripe_post_test_helpers_issuing_cards_card_shipping_ship"
  }

-- | Ship a testmode card
posttesthelpersissuingcardscardshippingship :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingcardscardshippingship env call = runStripeRequest env posttesthelpersissuingcardscardshippingshipEndpoint call

posttesthelpersissuingcardscardshippingsubmitEndpoint :: StripeEndpoint
posttesthelpersissuingcardscardshippingsubmitEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingCardsCardShippingSubmit"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/cards/{card}/shipping/submit"
  , endpointTable = "stripe_post_test_helpers_issuing_cards_card_shipping_submit"
  }

-- | Submit a testmode card
posttesthelpersissuingcardscardshippingsubmit :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingcardscardshippingsubmit env call = runStripeRequest env posttesthelpersissuingcardscardshippingsubmitEndpoint call

posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivateEndpoint :: StripeEndpoint
posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivateEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignActivate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/personalization_designs/{personalization_design}/activate"
  , endpointTable = "stripe_post_test_helpers_issuing_personalization_designs_personaliz"
  }

-- | Activate a testmode personalization design
posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivate :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivate env call = runStripeRequest env posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivateEndpoint call

posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivateEndpoint :: StripeEndpoint
posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivateEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignDeactivate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/personalization_designs/{personalization_design}/deactivate"
  , endpointTable = "stripe_post_test_helpers_issuing_personalization_design_2"
  }

-- | Deactivate a testmode personalization design
posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivate :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivate env call = runStripeRequest env posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivateEndpoint call

posttesthelpersissuingpersonalizationdesignspersonalizationdesignrejectEndpoint :: StripeEndpoint
posttesthelpersissuingpersonalizationdesignspersonalizationdesignrejectEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignReject"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/personalization_designs/{personalization_design}/reject"
  , endpointTable = "stripe_post_test_helpers_issuing_personalization_design_3"
  }

-- | Reject a testmode personalization design
posttesthelpersissuingpersonalizationdesignspersonalizationdesignreject :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingpersonalizationdesignspersonalizationdesignreject env call = runStripeRequest env posttesthelpersissuingpersonalizationdesignspersonalizationdesignrejectEndpoint call

posttesthelpersissuingsettlementsEndpoint :: StripeEndpoint
posttesthelpersissuingsettlementsEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingSettlements"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/settlements"
  , endpointTable = "stripe_post_test_helpers_issuing_settlements"
  }

-- | Create a test-mode settlement
posttesthelpersissuingsettlements :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingsettlements env call = runStripeRequest env posttesthelpersissuingsettlementsEndpoint call

posttesthelpersissuingsettlementssettlementcompleteEndpoint :: StripeEndpoint
posttesthelpersissuingsettlementssettlementcompleteEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingSettlementsSettlementComplete"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/settlements/{settlement}/complete"
  , endpointTable = "stripe_post_test_helpers_issuing_settlements_settlement_complete"
  }

-- | Complete a test-mode settlement
posttesthelpersissuingsettlementssettlementcomplete :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingsettlementssettlementcomplete env call = runStripeRequest env posttesthelpersissuingsettlementssettlementcompleteEndpoint call

posttesthelpersissuingtransactionscreateforcecaptureEndpoint :: StripeEndpoint
posttesthelpersissuingtransactionscreateforcecaptureEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingTransactionsCreateForceCapture"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/transactions/create_force_capture"
  , endpointTable = "stripe_post_test_helpers_issuing_transactions_create_force_capture"
  }

-- | Create a test-mode force capture
posttesthelpersissuingtransactionscreateforcecapture :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingtransactionscreateforcecapture env call = runStripeRequest env posttesthelpersissuingtransactionscreateforcecaptureEndpoint call

posttesthelpersissuingtransactionscreateunlinkedrefundEndpoint :: StripeEndpoint
posttesthelpersissuingtransactionscreateunlinkedrefundEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingTransactionsCreateUnlinkedRefund"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/transactions/create_unlinked_refund"
  , endpointTable = "stripe_post_test_helpers_issuing_transactions_create_unlinked_refun"
  }

-- | Create a test-mode unlinked refund
posttesthelpersissuingtransactionscreateunlinkedrefund :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingtransactionscreateunlinkedrefund env call = runStripeRequest env posttesthelpersissuingtransactionscreateunlinkedrefundEndpoint call

posttesthelpersissuingtransactionstransactionrefundEndpoint :: StripeEndpoint
posttesthelpersissuingtransactionstransactionrefundEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersIssuingTransactionsTransactionRefund"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/issuing/transactions/{transaction}/refund"
  , endpointTable = "stripe_post_test_helpers_issuing_transactions_transaction_refund"
  }

-- | Refund a test-mode transaction
posttesthelpersissuingtransactionstransactionrefund :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersissuingtransactionstransactionrefund env call = runStripeRequest env posttesthelpersissuingtransactionstransactionrefundEndpoint call

posttesthelpersrefundsrefundexpireEndpoint :: StripeEndpoint
posttesthelpersrefundsrefundexpireEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersRefundsRefundExpire"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/refunds/{refund}/expire"
  , endpointTable = "stripe_post_test_helpers_refunds_refund_expire"
  }

-- | Expire a pending refund.
posttesthelpersrefundsrefundexpire :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersrefundsrefundexpire env call = runStripeRequest env posttesthelpersrefundsrefundexpireEndpoint call

posttesthelpersterminalreadersreaderpresentpaymentmethodEndpoint :: StripeEndpoint
posttesthelpersterminalreadersreaderpresentpaymentmethodEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTerminalReadersReaderPresentPaymentMethod"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/terminal/readers/{reader}/present_payment_method"
  , endpointTable = "stripe_post_test_helpers_terminal_readers_reader_present_payment_me"
  }

-- | Simulate presenting a payment method
posttesthelpersterminalreadersreaderpresentpaymentmethod :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersterminalreadersreaderpresentpaymentmethod env call = runStripeRequest env posttesthelpersterminalreadersreaderpresentpaymentmethodEndpoint call

posttesthelpersterminalreadersreadersucceedinputcollectionEndpoint :: StripeEndpoint
posttesthelpersterminalreadersreadersucceedinputcollectionEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTerminalReadersReaderSucceedInputCollection"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/terminal/readers/{reader}/succeed_input_collection"
  , endpointTable = "stripe_post_test_helpers_terminal_readers_reader_succeed_input_coll"
  }

-- | Simulate a successful input collection
posttesthelpersterminalreadersreadersucceedinputcollection :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersterminalreadersreadersucceedinputcollection env call = runStripeRequest env posttesthelpersterminalreadersreadersucceedinputcollectionEndpoint call

posttesthelpersterminalreadersreadertimeoutinputcollectionEndpoint :: StripeEndpoint
posttesthelpersterminalreadersreadertimeoutinputcollectionEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTerminalReadersReaderTimeoutInputCollection"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/terminal/readers/{reader}/timeout_input_collection"
  , endpointTable = "stripe_post_test_helpers_terminal_readers_reader_timeout_input_coll"
  }

-- | Simulate an input collection timeout
posttesthelpersterminalreadersreadertimeoutinputcollection :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelpersterminalreadersreadertimeoutinputcollection env call = runStripeRequest env posttesthelpersterminalreadersreadertimeoutinputcollectionEndpoint call

gettesthelperstestclocksEndpoint :: StripeEndpoint
gettesthelperstestclocksEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "GetTestHelpersTestClocks"
  , endpointMethod = "GET"
  , endpointPath = "/v1/test_helpers/test_clocks"
  , endpointTable = "stripe_get_test_helpers_test_clocks"
  }

-- | List all test clocks
gettesthelperstestclocks :: AppEnv -> StripeCall -> IO (Either Text Value)
gettesthelperstestclocks env call = runStripeRequest env gettesthelperstestclocksEndpoint call

posttesthelperstestclocksEndpoint :: StripeEndpoint
posttesthelperstestclocksEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTestClocks"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/test_clocks"
  , endpointTable = "stripe_post_test_helpers_test_clocks"
  }

-- | Create a test clock
posttesthelperstestclocks :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstestclocks env call = runStripeRequest env posttesthelperstestclocksEndpoint call

deletetesthelperstestclockstestclockEndpoint :: StripeEndpoint
deletetesthelperstestclockstestclockEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "DeleteTestHelpersTestClocksTestClock"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/test_helpers/test_clocks/{test_clock}"
  , endpointTable = "stripe_delete_test_helpers_test_clocks_test_clock"
  }

-- | Delete a test clock
deletetesthelperstestclockstestclock :: AppEnv -> StripeCall -> IO (Either Text Value)
deletetesthelperstestclockstestclock env call = runStripeRequest env deletetesthelperstestclockstestclockEndpoint call

gettesthelperstestclockstestclockEndpoint :: StripeEndpoint
gettesthelperstestclockstestclockEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "GetTestHelpersTestClocksTestClock"
  , endpointMethod = "GET"
  , endpointPath = "/v1/test_helpers/test_clocks/{test_clock}"
  , endpointTable = "stripe_get_test_helpers_test_clocks_test_clock"
  }

-- | Retrieve a test clock
gettesthelperstestclockstestclock :: AppEnv -> StripeCall -> IO (Either Text Value)
gettesthelperstestclockstestclock env call = runStripeRequest env gettesthelperstestclockstestclockEndpoint call

posttesthelperstestclockstestclockadvanceEndpoint :: StripeEndpoint
posttesthelperstestclockstestclockadvanceEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTestClocksTestClockAdvance"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/test_clocks/{test_clock}/advance"
  , endpointTable = "stripe_post_test_helpers_test_clocks_test_clock_advance"
  }

-- | Advance a test clock
posttesthelperstestclockstestclockadvance :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstestclockstestclockadvance env call = runStripeRequest env posttesthelperstestclockstestclockadvanceEndpoint call

posttesthelperstreasuryinboundtransfersidfailEndpoint :: StripeEndpoint
posttesthelperstreasuryinboundtransfersidfailEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryInboundTransfersIdFail"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/inbound_transfers/{id}/fail"
  , endpointTable = "stripe_post_test_helpers_treasury_inbound_transfers_id_fail"
  }

-- | Test mode: Fail an InboundTransfer
posttesthelperstreasuryinboundtransfersidfail :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryinboundtransfersidfail env call = runStripeRequest env posttesthelperstreasuryinboundtransfersidfailEndpoint call

posttesthelperstreasuryinboundtransfersidreturnEndpoint :: StripeEndpoint
posttesthelperstreasuryinboundtransfersidreturnEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryInboundTransfersIdReturn"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/inbound_transfers/{id}/return"
  , endpointTable = "stripe_post_test_helpers_treasury_inbound_transfers_id_return"
  }

-- | Test mode: Return an InboundTransfer
posttesthelperstreasuryinboundtransfersidreturn :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryinboundtransfersidreturn env call = runStripeRequest env posttesthelperstreasuryinboundtransfersidreturnEndpoint call

posttesthelperstreasuryinboundtransfersidsucceedEndpoint :: StripeEndpoint
posttesthelperstreasuryinboundtransfersidsucceedEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryInboundTransfersIdSucceed"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/inbound_transfers/{id}/succeed"
  , endpointTable = "stripe_post_test_helpers_treasury_inbound_transfers_id_succeed"
  }

-- | Test mode: Succeed an InboundTransfer
posttesthelperstreasuryinboundtransfersidsucceed :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryinboundtransfersidsucceed env call = runStripeRequest env posttesthelperstreasuryinboundtransfersidsucceedEndpoint call

posttesthelperstreasuryoutboundpaymentsidEndpoint :: StripeEndpoint
posttesthelperstreasuryoutboundpaymentsidEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryOutboundPaymentsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/outbound_payments/{id}"
  , endpointTable = "stripe_post_test_helpers_treasury_outbound_payments_id"
  }

-- | Test mode: Update an OutboundPayment
posttesthelperstreasuryoutboundpaymentsid :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryoutboundpaymentsid env call = runStripeRequest env posttesthelperstreasuryoutboundpaymentsidEndpoint call

posttesthelperstreasuryoutboundpaymentsidfailEndpoint :: StripeEndpoint
posttesthelperstreasuryoutboundpaymentsidfailEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryOutboundPaymentsIdFail"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/outbound_payments/{id}/fail"
  , endpointTable = "stripe_post_test_helpers_treasury_outbound_payments_id_fail"
  }

-- | Test mode: Fail an OutboundPayment
posttesthelperstreasuryoutboundpaymentsidfail :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryoutboundpaymentsidfail env call = runStripeRequest env posttesthelperstreasuryoutboundpaymentsidfailEndpoint call

posttesthelperstreasuryoutboundpaymentsidpostEndpoint :: StripeEndpoint
posttesthelperstreasuryoutboundpaymentsidpostEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryOutboundPaymentsIdPost"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/outbound_payments/{id}/post"
  , endpointTable = "stripe_post_test_helpers_treasury_outbound_payments_id_post"
  }

-- | Test mode: Post an OutboundPayment
posttesthelperstreasuryoutboundpaymentsidpost :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryoutboundpaymentsidpost env call = runStripeRequest env posttesthelperstreasuryoutboundpaymentsidpostEndpoint call

posttesthelperstreasuryoutboundpaymentsidreturnEndpoint :: StripeEndpoint
posttesthelperstreasuryoutboundpaymentsidreturnEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryOutboundPaymentsIdReturn"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/outbound_payments/{id}/return"
  , endpointTable = "stripe_post_test_helpers_treasury_outbound_payments_id_return"
  }

-- | Test mode: Return an OutboundPayment
posttesthelperstreasuryoutboundpaymentsidreturn :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryoutboundpaymentsidreturn env call = runStripeRequest env posttesthelperstreasuryoutboundpaymentsidreturnEndpoint call

posttesthelperstreasuryoutboundtransfersoutboundtransferEndpoint :: StripeEndpoint
posttesthelperstreasuryoutboundtransfersoutboundtransferEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryOutboundTransfersOutboundTransfer"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/outbound_transfers/{outbound_transfer}"
  , endpointTable = "stripe_post_test_helpers_treasury_outbound_transfers_outbound_trans"
  }

-- | Test mode: Update an OutboundTransfer
posttesthelperstreasuryoutboundtransfersoutboundtransfer :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryoutboundtransfersoutboundtransfer env call = runStripeRequest env posttesthelperstreasuryoutboundtransfersoutboundtransferEndpoint call

posttesthelperstreasuryoutboundtransfersoutboundtransferfailEndpoint :: StripeEndpoint
posttesthelperstreasuryoutboundtransfersoutboundtransferfailEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryOutboundTransfersOutboundTransferFail"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/outbound_transfers/{outbound_transfer}/fail"
  , endpointTable = "stripe_post_test_helpers_treasury_outbound_transfers_ou_2"
  }

-- | Test mode: Fail an OutboundTransfer
posttesthelperstreasuryoutboundtransfersoutboundtransferfail :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryoutboundtransfersoutboundtransferfail env call = runStripeRequest env posttesthelperstreasuryoutboundtransfersoutboundtransferfailEndpoint call

posttesthelperstreasuryoutboundtransfersoutboundtransferpostEndpoint :: StripeEndpoint
posttesthelperstreasuryoutboundtransfersoutboundtransferpostEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryOutboundTransfersOutboundTransferPost"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/outbound_transfers/{outbound_transfer}/post"
  , endpointTable = "stripe_post_test_helpers_treasury_outbound_transfers_ou_3"
  }

-- | Test mode: Post an OutboundTransfer
posttesthelperstreasuryoutboundtransfersoutboundtransferpost :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryoutboundtransfersoutboundtransferpost env call = runStripeRequest env posttesthelperstreasuryoutboundtransfersoutboundtransferpostEndpoint call

posttesthelperstreasuryoutboundtransfersoutboundtransferreturnEndpoint :: StripeEndpoint
posttesthelperstreasuryoutboundtransfersoutboundtransferreturnEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryOutboundTransfersOutboundTransferReturn"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/outbound_transfers/{outbound_transfer}/return"
  , endpointTable = "stripe_post_test_helpers_treasury_outbound_transfers_ou_4"
  }

-- | Test mode: Return an OutboundTransfer
posttesthelperstreasuryoutboundtransfersoutboundtransferreturn :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryoutboundtransfersoutboundtransferreturn env call = runStripeRequest env posttesthelperstreasuryoutboundtransfersoutboundtransferreturnEndpoint call

posttesthelperstreasuryreceivedcreditsEndpoint :: StripeEndpoint
posttesthelperstreasuryreceivedcreditsEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryReceivedCredits"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/received_credits"
  , endpointTable = "stripe_post_test_helpers_treasury_received_credits"
  }

-- | Test mode: Create a ReceivedCredit
posttesthelperstreasuryreceivedcredits :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryreceivedcredits env call = runStripeRequest env posttesthelperstreasuryreceivedcreditsEndpoint call

posttesthelperstreasuryreceiveddebitsEndpoint :: StripeEndpoint
posttesthelperstreasuryreceiveddebitsEndpoint = StripeEndpoint
  { endpointResource = "test_helpers"
  , endpointName = "PostTestHelpersTreasuryReceivedDebits"
  , endpointMethod = "POST"
  , endpointPath = "/v1/test_helpers/treasury/received_debits"
  , endpointTable = "stripe_post_test_helpers_treasury_received_debits"
  }

-- | Test mode: Create a ReceivedDebit
posttesthelperstreasuryreceiveddebits :: AppEnv -> StripeCall -> IO (Either Text Value)
posttesthelperstreasuryreceiveddebits env call = runStripeRequest env posttesthelperstreasuryreceiveddebitsEndpoint call

testHelpersEndpoints :: [StripeEndpoint]
testHelpersEndpoints =
  [ posttesthelpersconfirmationtokensEndpoint
  , posttesthelperscustomerscustomerfundcashbalanceEndpoint
  , posttesthelpersissuingauthorizationsEndpoint
  , posttesthelpersissuingauthorizationsauthorizationcaptureEndpoint
  , posttesthelpersissuingauthorizationsauthorizationexpireEndpoint
  , posttesthelpersissuingauthorizationsauthorizationfinalizeamountEndpoint
  , posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespondEndpoint
  , posttesthelpersissuingauthorizationsauthorizationincrementEndpoint
  , posttesthelpersissuingauthorizationsauthorizationreverseEndpoint
  , posttesthelpersissuingcardscardshippingdeliverEndpoint
  , posttesthelpersissuingcardscardshippingfailEndpoint
  , posttesthelpersissuingcardscardshippingreturnEndpoint
  , posttesthelpersissuingcardscardshippingshipEndpoint
  , posttesthelpersissuingcardscardshippingsubmitEndpoint
  , posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivateEndpoint
  , posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivateEndpoint
  , posttesthelpersissuingpersonalizationdesignspersonalizationdesignrejectEndpoint
  , posttesthelpersissuingsettlementsEndpoint
  , posttesthelpersissuingsettlementssettlementcompleteEndpoint
  , posttesthelpersissuingtransactionscreateforcecaptureEndpoint
  , posttesthelpersissuingtransactionscreateunlinkedrefundEndpoint
  , posttesthelpersissuingtransactionstransactionrefundEndpoint
  , posttesthelpersrefundsrefundexpireEndpoint
  , posttesthelpersterminalreadersreaderpresentpaymentmethodEndpoint
  , posttesthelpersterminalreadersreadersucceedinputcollectionEndpoint
  , posttesthelpersterminalreadersreadertimeoutinputcollectionEndpoint
  , gettesthelperstestclocksEndpoint
  , posttesthelperstestclocksEndpoint
  , deletetesthelperstestclockstestclockEndpoint
  , gettesthelperstestclockstestclockEndpoint
  , posttesthelperstestclockstestclockadvanceEndpoint
  , posttesthelperstreasuryinboundtransfersidfailEndpoint
  , posttesthelperstreasuryinboundtransfersidreturnEndpoint
  , posttesthelperstreasuryinboundtransfersidsucceedEndpoint
  , posttesthelperstreasuryoutboundpaymentsidEndpoint
  , posttesthelperstreasuryoutboundpaymentsidfailEndpoint
  , posttesthelperstreasuryoutboundpaymentsidpostEndpoint
  , posttesthelperstreasuryoutboundpaymentsidreturnEndpoint
  , posttesthelperstreasuryoutboundtransfersoutboundtransferEndpoint
  , posttesthelperstreasuryoutboundtransfersoutboundtransferfailEndpoint
  , posttesthelperstreasuryoutboundtransfersoutboundtransferpostEndpoint
  , posttesthelperstreasuryoutboundtransfersoutboundtransferreturnEndpoint
  , posttesthelperstreasuryreceivedcreditsEndpoint
  , posttesthelperstreasuryreceiveddebitsEndpoint
  ]

testHelpersEndpointMap :: [(Text, StripeEndpoint)]
testHelpersEndpointMap =
  [ ("PostTestHelpersConfirmationTokens", posttesthelpersconfirmationtokensEndpoint)
  , ("PostTestHelpersCustomersCustomerFundCashBalance", posttesthelperscustomerscustomerfundcashbalanceEndpoint)
  , ("PostTestHelpersIssuingAuthorizations", posttesthelpersissuingauthorizationsEndpoint)
  , ("PostTestHelpersIssuingAuthorizationsAuthorizationCapture", posttesthelpersissuingauthorizationsauthorizationcaptureEndpoint)
  , ("PostTestHelpersIssuingAuthorizationsAuthorizationExpire", posttesthelpersissuingauthorizationsauthorizationexpireEndpoint)
  , ("PostTestHelpersIssuingAuthorizationsAuthorizationFinalizeAmount", posttesthelpersissuingauthorizationsauthorizationfinalizeamountEndpoint)
  , ("PostTestHelpersIssuingAuthorizationsAuthorizationFraudChallengesRespond", posttesthelpersissuingauthorizationsauthorizationfraudchallengesrespondEndpoint)
  , ("PostTestHelpersIssuingAuthorizationsAuthorizationIncrement", posttesthelpersissuingauthorizationsauthorizationincrementEndpoint)
  , ("PostTestHelpersIssuingAuthorizationsAuthorizationReverse", posttesthelpersissuingauthorizationsauthorizationreverseEndpoint)
  , ("PostTestHelpersIssuingCardsCardShippingDeliver", posttesthelpersissuingcardscardshippingdeliverEndpoint)
  , ("PostTestHelpersIssuingCardsCardShippingFail", posttesthelpersissuingcardscardshippingfailEndpoint)
  , ("PostTestHelpersIssuingCardsCardShippingReturn", posttesthelpersissuingcardscardshippingreturnEndpoint)
  , ("PostTestHelpersIssuingCardsCardShippingShip", posttesthelpersissuingcardscardshippingshipEndpoint)
  , ("PostTestHelpersIssuingCardsCardShippingSubmit", posttesthelpersissuingcardscardshippingsubmitEndpoint)
  , ("PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignActivate", posttesthelpersissuingpersonalizationdesignspersonalizationdesignactivateEndpoint)
  , ("PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignDeactivate", posttesthelpersissuingpersonalizationdesignspersonalizationdesigndeactivateEndpoint)
  , ("PostTestHelpersIssuingPersonalizationDesignsPersonalizationDesignReject", posttesthelpersissuingpersonalizationdesignspersonalizationdesignrejectEndpoint)
  , ("PostTestHelpersIssuingSettlements", posttesthelpersissuingsettlementsEndpoint)
  , ("PostTestHelpersIssuingSettlementsSettlementComplete", posttesthelpersissuingsettlementssettlementcompleteEndpoint)
  , ("PostTestHelpersIssuingTransactionsCreateForceCapture", posttesthelpersissuingtransactionscreateforcecaptureEndpoint)
  , ("PostTestHelpersIssuingTransactionsCreateUnlinkedRefund", posttesthelpersissuingtransactionscreateunlinkedrefundEndpoint)
  , ("PostTestHelpersIssuingTransactionsTransactionRefund", posttesthelpersissuingtransactionstransactionrefundEndpoint)
  , ("PostTestHelpersRefundsRefundExpire", posttesthelpersrefundsrefundexpireEndpoint)
  , ("PostTestHelpersTerminalReadersReaderPresentPaymentMethod", posttesthelpersterminalreadersreaderpresentpaymentmethodEndpoint)
  , ("PostTestHelpersTerminalReadersReaderSucceedInputCollection", posttesthelpersterminalreadersreadersucceedinputcollectionEndpoint)
  , ("PostTestHelpersTerminalReadersReaderTimeoutInputCollection", posttesthelpersterminalreadersreadertimeoutinputcollectionEndpoint)
  , ("GetTestHelpersTestClocks", gettesthelperstestclocksEndpoint)
  , ("PostTestHelpersTestClocks", posttesthelperstestclocksEndpoint)
  , ("DeleteTestHelpersTestClocksTestClock", deletetesthelperstestclockstestclockEndpoint)
  , ("GetTestHelpersTestClocksTestClock", gettesthelperstestclockstestclockEndpoint)
  , ("PostTestHelpersTestClocksTestClockAdvance", posttesthelperstestclockstestclockadvanceEndpoint)
  , ("PostTestHelpersTreasuryInboundTransfersIdFail", posttesthelperstreasuryinboundtransfersidfailEndpoint)
  , ("PostTestHelpersTreasuryInboundTransfersIdReturn", posttesthelperstreasuryinboundtransfersidreturnEndpoint)
  , ("PostTestHelpersTreasuryInboundTransfersIdSucceed", posttesthelperstreasuryinboundtransfersidsucceedEndpoint)
  , ("PostTestHelpersTreasuryOutboundPaymentsId", posttesthelperstreasuryoutboundpaymentsidEndpoint)
  , ("PostTestHelpersTreasuryOutboundPaymentsIdFail", posttesthelperstreasuryoutboundpaymentsidfailEndpoint)
  , ("PostTestHelpersTreasuryOutboundPaymentsIdPost", posttesthelperstreasuryoutboundpaymentsidpostEndpoint)
  , ("PostTestHelpersTreasuryOutboundPaymentsIdReturn", posttesthelperstreasuryoutboundpaymentsidreturnEndpoint)
  , ("PostTestHelpersTreasuryOutboundTransfersOutboundTransfer", posttesthelperstreasuryoutboundtransfersoutboundtransferEndpoint)
  , ("PostTestHelpersTreasuryOutboundTransfersOutboundTransferFail", posttesthelperstreasuryoutboundtransfersoutboundtransferfailEndpoint)
  , ("PostTestHelpersTreasuryOutboundTransfersOutboundTransferPost", posttesthelperstreasuryoutboundtransfersoutboundtransferpostEndpoint)
  , ("PostTestHelpersTreasuryOutboundTransfersOutboundTransferReturn", posttesthelperstreasuryoutboundtransfersoutboundtransferreturnEndpoint)
  , ("PostTestHelpersTreasuryReceivedCredits", posttesthelperstreasuryreceivedcreditsEndpoint)
  , ("PostTestHelpersTreasuryReceivedDebits", posttesthelperstreasuryreceiveddebitsEndpoint)
  ]
