{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.PaymentIntents
  ( getpaymentintents
  , postpaymentintents
  , getpaymentintentssearch
  , getpaymentintentsintent
  , postpaymentintentsintent
  , getpaymentintentsintentamountdetailslineitems
  , postpaymentintentsintentapplycustomerbalance
  , postpaymentintentsintentcancel
  , postpaymentintentsintentcapture
  , postpaymentintentsintentconfirm
  , postpaymentintentsintentincrementauthorization
  , postpaymentintentsintentverifymicrodeposits
  , paymentIntentsEndpoints
  , paymentIntentsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpaymentintentsEndpoint :: StripeEndpoint
getpaymentintentsEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "GetPaymentIntents"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_intents"
  , endpointTable = "stripe_get_payment_intents"
  }

-- | List all PaymentIntents
getpaymentintents :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentintents env call = runStripeRequest env getpaymentintentsEndpoint call

postpaymentintentsEndpoint :: StripeEndpoint
postpaymentintentsEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "PostPaymentIntents"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_intents"
  , endpointTable = "stripe_post_payment_intents"
  }

-- | Create a PaymentIntent
postpaymentintents :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentintents env call = runStripeRequest env postpaymentintentsEndpoint call

getpaymentintentssearchEndpoint :: StripeEndpoint
getpaymentintentssearchEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "GetPaymentIntentsSearch"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_intents/search"
  , endpointTable = "stripe_get_payment_intents_search"
  }

-- | Search PaymentIntents
getpaymentintentssearch :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentintentssearch env call = runStripeRequest env getpaymentintentssearchEndpoint call

getpaymentintentsintentEndpoint :: StripeEndpoint
getpaymentintentsintentEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "GetPaymentIntentsIntent"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_intents/{intent}"
  , endpointTable = "stripe_get_payment_intents_intent"
  }

-- | Retrieve a PaymentIntent
getpaymentintentsintent :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentintentsintent env call = runStripeRequest env getpaymentintentsintentEndpoint call

postpaymentintentsintentEndpoint :: StripeEndpoint
postpaymentintentsintentEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "PostPaymentIntentsIntent"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_intents/{intent}"
  , endpointTable = "stripe_post_payment_intents_intent"
  }

-- | Update a PaymentIntent
postpaymentintentsintent :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentintentsintent env call = runStripeRequest env postpaymentintentsintentEndpoint call

getpaymentintentsintentamountdetailslineitemsEndpoint :: StripeEndpoint
getpaymentintentsintentamountdetailslineitemsEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "GetPaymentIntentsIntentAmountDetailsLineItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_intents/{intent}/amount_details_line_items"
  , endpointTable = "stripe_get_payment_intents_intent_amount_details_line_items"
  }

-- | List all PaymentIntent LineItems
getpaymentintentsintentamountdetailslineitems :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentintentsintentamountdetailslineitems env call = runStripeRequest env getpaymentintentsintentamountdetailslineitemsEndpoint call

postpaymentintentsintentapplycustomerbalanceEndpoint :: StripeEndpoint
postpaymentintentsintentapplycustomerbalanceEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "PostPaymentIntentsIntentApplyCustomerBalance"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_intents/{intent}/apply_customer_balance"
  , endpointTable = "stripe_post_payment_intents_intent_apply_customer_balance"
  }

-- | Reconcile a customer_balance PaymentIntent
postpaymentintentsintentapplycustomerbalance :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentintentsintentapplycustomerbalance env call = runStripeRequest env postpaymentintentsintentapplycustomerbalanceEndpoint call

postpaymentintentsintentcancelEndpoint :: StripeEndpoint
postpaymentintentsintentcancelEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "PostPaymentIntentsIntentCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_intents/{intent}/cancel"
  , endpointTable = "stripe_post_payment_intents_intent_cancel"
  }

-- | Cancel a PaymentIntent
postpaymentintentsintentcancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentintentsintentcancel env call = runStripeRequest env postpaymentintentsintentcancelEndpoint call

postpaymentintentsintentcaptureEndpoint :: StripeEndpoint
postpaymentintentsintentcaptureEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "PostPaymentIntentsIntentCapture"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_intents/{intent}/capture"
  , endpointTable = "stripe_post_payment_intents_intent_capture"
  }

-- | Capture a PaymentIntent
postpaymentintentsintentcapture :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentintentsintentcapture env call = runStripeRequest env postpaymentintentsintentcaptureEndpoint call

postpaymentintentsintentconfirmEndpoint :: StripeEndpoint
postpaymentintentsintentconfirmEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "PostPaymentIntentsIntentConfirm"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_intents/{intent}/confirm"
  , endpointTable = "stripe_post_payment_intents_intent_confirm"
  }

-- | Confirm a PaymentIntent
postpaymentintentsintentconfirm :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentintentsintentconfirm env call = runStripeRequest env postpaymentintentsintentconfirmEndpoint call

postpaymentintentsintentincrementauthorizationEndpoint :: StripeEndpoint
postpaymentintentsintentincrementauthorizationEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "PostPaymentIntentsIntentIncrementAuthorization"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_intents/{intent}/increment_authorization"
  , endpointTable = "stripe_post_payment_intents_intent_increment_authorization"
  }

-- | Increment an authorization
postpaymentintentsintentincrementauthorization :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentintentsintentincrementauthorization env call = runStripeRequest env postpaymentintentsintentincrementauthorizationEndpoint call

postpaymentintentsintentverifymicrodepositsEndpoint :: StripeEndpoint
postpaymentintentsintentverifymicrodepositsEndpoint = StripeEndpoint
  { endpointResource = "payment_intents"
  , endpointName = "PostPaymentIntentsIntentVerifyMicrodeposits"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_intents/{intent}/verify_microdeposits"
  , endpointTable = "stripe_post_payment_intents_intent_verify_microdeposits"
  }

-- | Verify microdeposits on a PaymentIntent
postpaymentintentsintentverifymicrodeposits :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentintentsintentverifymicrodeposits env call = runStripeRequest env postpaymentintentsintentverifymicrodepositsEndpoint call

paymentIntentsEndpoints :: [StripeEndpoint]
paymentIntentsEndpoints =
  [ getpaymentintentsEndpoint
  , postpaymentintentsEndpoint
  , getpaymentintentssearchEndpoint
  , getpaymentintentsintentEndpoint
  , postpaymentintentsintentEndpoint
  , getpaymentintentsintentamountdetailslineitemsEndpoint
  , postpaymentintentsintentapplycustomerbalanceEndpoint
  , postpaymentintentsintentcancelEndpoint
  , postpaymentintentsintentcaptureEndpoint
  , postpaymentintentsintentconfirmEndpoint
  , postpaymentintentsintentincrementauthorizationEndpoint
  , postpaymentintentsintentverifymicrodepositsEndpoint
  ]

paymentIntentsEndpointMap :: [(Text, StripeEndpoint)]
paymentIntentsEndpointMap =
  [ ("GetPaymentIntents", getpaymentintentsEndpoint)
  , ("PostPaymentIntents", postpaymentintentsEndpoint)
  , ("GetPaymentIntentsSearch", getpaymentintentssearchEndpoint)
  , ("GetPaymentIntentsIntent", getpaymentintentsintentEndpoint)
  , ("PostPaymentIntentsIntent", postpaymentintentsintentEndpoint)
  , ("GetPaymentIntentsIntentAmountDetailsLineItems", getpaymentintentsintentamountdetailslineitemsEndpoint)
  , ("PostPaymentIntentsIntentApplyCustomerBalance", postpaymentintentsintentapplycustomerbalanceEndpoint)
  , ("PostPaymentIntentsIntentCancel", postpaymentintentsintentcancelEndpoint)
  , ("PostPaymentIntentsIntentCapture", postpaymentintentsintentcaptureEndpoint)
  , ("PostPaymentIntentsIntentConfirm", postpaymentintentsintentconfirmEndpoint)
  , ("PostPaymentIntentsIntentIncrementAuthorization", postpaymentintentsintentincrementauthorizationEndpoint)
  , ("PostPaymentIntentsIntentVerifyMicrodeposits", postpaymentintentsintentverifymicrodepositsEndpoint)
  ]
