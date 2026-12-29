{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.PaymentAttemptRecords
  ( getpaymentattemptrecords
  , getpaymentattemptrecordsid
  , paymentAttemptRecordsEndpoints
  , paymentAttemptRecordsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpaymentattemptrecordsEndpoint :: StripeEndpoint
getpaymentattemptrecordsEndpoint = StripeEndpoint
  { endpointResource = "payment_attempt_records"
  , endpointName = "GetPaymentAttemptRecords"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_attempt_records"
  , endpointTable = "stripe_get_payment_attempt_records"
  }

-- | List Payment Attempt Records
getpaymentattemptrecords :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentattemptrecords env call = runStripeRequest env getpaymentattemptrecordsEndpoint call

getpaymentattemptrecordsidEndpoint :: StripeEndpoint
getpaymentattemptrecordsidEndpoint = StripeEndpoint
  { endpointResource = "payment_attempt_records"
  , endpointName = "GetPaymentAttemptRecordsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_attempt_records/{id}"
  , endpointTable = "stripe_get_payment_attempt_records_id"
  }

-- | Retrieve a Payment Attempt Record
getpaymentattemptrecordsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentattemptrecordsid env call = runStripeRequest env getpaymentattemptrecordsidEndpoint call

paymentAttemptRecordsEndpoints :: [StripeEndpoint]
paymentAttemptRecordsEndpoints =
  [ getpaymentattemptrecordsEndpoint
  , getpaymentattemptrecordsidEndpoint
  ]

paymentAttemptRecordsEndpointMap :: [(Text, StripeEndpoint)]
paymentAttemptRecordsEndpointMap =
  [ ("GetPaymentAttemptRecords", getpaymentattemptrecordsEndpoint)
  , ("GetPaymentAttemptRecordsId", getpaymentattemptrecordsidEndpoint)
  ]
