{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.PaymentRecords
  ( getpaymentrecords
  , postpaymentrecordsreportpayment
  , getpaymentrecordsid
  , postpaymentrecordsidreportpaymentattempt
  , postpaymentrecordsidreportpaymentattemptcanceled
  , postpaymentrecordsidreportpaymentattemptfailed
  , postpaymentrecordsidreportpaymentattemptguaranteed
  , postpaymentrecordsidreportpaymentattemptinformational
  , postpaymentrecordsidreportrefund
  , paymentRecordsEndpoints
  , paymentRecordsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpaymentrecordsEndpoint :: StripeEndpoint
getpaymentrecordsEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "GetPaymentRecords"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_records"
  , endpointTable = "stripe_get_payment_records"
  }

-- | List Payment Records
getpaymentrecords :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentrecords env call = runStripeRequest env getpaymentrecordsEndpoint call

postpaymentrecordsreportpaymentEndpoint :: StripeEndpoint
postpaymentrecordsreportpaymentEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "PostPaymentRecordsReportPayment"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_records/report_payment"
  , endpointTable = "stripe_post_payment_records_report_payment"
  }

-- | Report a payment
postpaymentrecordsreportpayment :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentrecordsreportpayment env call = runStripeRequest env postpaymentrecordsreportpaymentEndpoint call

getpaymentrecordsidEndpoint :: StripeEndpoint
getpaymentrecordsidEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "GetPaymentRecordsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_records/{id}"
  , endpointTable = "stripe_get_payment_records_id"
  }

-- | Retrieve a Payment Record
getpaymentrecordsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentrecordsid env call = runStripeRequest env getpaymentrecordsidEndpoint call

postpaymentrecordsidreportpaymentattemptEndpoint :: StripeEndpoint
postpaymentrecordsidreportpaymentattemptEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "PostPaymentRecordsIdReportPaymentAttempt"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_records/{id}/report_payment_attempt"
  , endpointTable = "stripe_post_payment_records_id_report_payment_attempt"
  }

-- | Report a payment attempt
postpaymentrecordsidreportpaymentattempt :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentrecordsidreportpaymentattempt env call = runStripeRequest env postpaymentrecordsidreportpaymentattemptEndpoint call

postpaymentrecordsidreportpaymentattemptcanceledEndpoint :: StripeEndpoint
postpaymentrecordsidreportpaymentattemptcanceledEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "PostPaymentRecordsIdReportPaymentAttemptCanceled"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_records/{id}/report_payment_attempt_canceled"
  , endpointTable = "stripe_post_payment_records_id_report_payment_attempt_canceled"
  }

-- | Report payment attempt canceled
postpaymentrecordsidreportpaymentattemptcanceled :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentrecordsidreportpaymentattemptcanceled env call = runStripeRequest env postpaymentrecordsidreportpaymentattemptcanceledEndpoint call

postpaymentrecordsidreportpaymentattemptfailedEndpoint :: StripeEndpoint
postpaymentrecordsidreportpaymentattemptfailedEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "PostPaymentRecordsIdReportPaymentAttemptFailed"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_records/{id}/report_payment_attempt_failed"
  , endpointTable = "stripe_post_payment_records_id_report_payment_attempt_failed"
  }

-- | Report payment attempt failed
postpaymentrecordsidreportpaymentattemptfailed :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentrecordsidreportpaymentattemptfailed env call = runStripeRequest env postpaymentrecordsidreportpaymentattemptfailedEndpoint call

postpaymentrecordsidreportpaymentattemptguaranteedEndpoint :: StripeEndpoint
postpaymentrecordsidreportpaymentattemptguaranteedEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "PostPaymentRecordsIdReportPaymentAttemptGuaranteed"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_records/{id}/report_payment_attempt_guaranteed"
  , endpointTable = "stripe_post_payment_records_id_report_payment_attempt_guaranteed"
  }

-- | Report payment attempt guaranteed
postpaymentrecordsidreportpaymentattemptguaranteed :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentrecordsidreportpaymentattemptguaranteed env call = runStripeRequest env postpaymentrecordsidreportpaymentattemptguaranteedEndpoint call

postpaymentrecordsidreportpaymentattemptinformationalEndpoint :: StripeEndpoint
postpaymentrecordsidreportpaymentattemptinformationalEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "PostPaymentRecordsIdReportPaymentAttemptInformational"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_records/{id}/report_payment_attempt_informational"
  , endpointTable = "stripe_post_payment_records_id_report_payment_attempt_informational"
  }

-- | Report payment attempt informational
postpaymentrecordsidreportpaymentattemptinformational :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentrecordsidreportpaymentattemptinformational env call = runStripeRequest env postpaymentrecordsidreportpaymentattemptinformationalEndpoint call

postpaymentrecordsidreportrefundEndpoint :: StripeEndpoint
postpaymentrecordsidreportrefundEndpoint = StripeEndpoint
  { endpointResource = "payment_records"
  , endpointName = "PostPaymentRecordsIdReportRefund"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_records/{id}/report_refund"
  , endpointTable = "stripe_post_payment_records_id_report_refund"
  }

-- | Report a refund
postpaymentrecordsidreportrefund :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentrecordsidreportrefund env call = runStripeRequest env postpaymentrecordsidreportrefundEndpoint call

paymentRecordsEndpoints :: [StripeEndpoint]
paymentRecordsEndpoints =
  [ getpaymentrecordsEndpoint
  , postpaymentrecordsreportpaymentEndpoint
  , getpaymentrecordsidEndpoint
  , postpaymentrecordsidreportpaymentattemptEndpoint
  , postpaymentrecordsidreportpaymentattemptcanceledEndpoint
  , postpaymentrecordsidreportpaymentattemptfailedEndpoint
  , postpaymentrecordsidreportpaymentattemptguaranteedEndpoint
  , postpaymentrecordsidreportpaymentattemptinformationalEndpoint
  , postpaymentrecordsidreportrefundEndpoint
  ]

paymentRecordsEndpointMap :: [(Text, StripeEndpoint)]
paymentRecordsEndpointMap =
  [ ("GetPaymentRecords", getpaymentrecordsEndpoint)
  , ("PostPaymentRecordsReportPayment", postpaymentrecordsreportpaymentEndpoint)
  , ("GetPaymentRecordsId", getpaymentrecordsidEndpoint)
  , ("PostPaymentRecordsIdReportPaymentAttempt", postpaymentrecordsidreportpaymentattemptEndpoint)
  , ("PostPaymentRecordsIdReportPaymentAttemptCanceled", postpaymentrecordsidreportpaymentattemptcanceledEndpoint)
  , ("PostPaymentRecordsIdReportPaymentAttemptFailed", postpaymentrecordsidreportpaymentattemptfailedEndpoint)
  , ("PostPaymentRecordsIdReportPaymentAttemptGuaranteed", postpaymentrecordsidreportpaymentattemptguaranteedEndpoint)
  , ("PostPaymentRecordsIdReportPaymentAttemptInformational", postpaymentrecordsidreportpaymentattemptinformationalEndpoint)
  , ("PostPaymentRecordsIdReportRefund", postpaymentrecordsidreportrefundEndpoint)
  ]
