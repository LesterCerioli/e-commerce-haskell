{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.PaymentMethods
  ( getpaymentmethods
  , postpaymentmethods
  , getpaymentmethodspaymentmethod
  , postpaymentmethodspaymentmethod
  , postpaymentmethodspaymentmethodattach
  , postpaymentmethodspaymentmethoddetach
  , paymentMethodsEndpoints
  , paymentMethodsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpaymentmethodsEndpoint :: StripeEndpoint
getpaymentmethodsEndpoint = StripeEndpoint
  { endpointResource = "payment_methods"
  , endpointName = "GetPaymentMethods"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_methods"
  , endpointTable = "stripe_get_payment_methods"
  }

-- | List PaymentMethods
getpaymentmethods :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentmethods env call = runStripeRequest env getpaymentmethodsEndpoint call

postpaymentmethodsEndpoint :: StripeEndpoint
postpaymentmethodsEndpoint = StripeEndpoint
  { endpointResource = "payment_methods"
  , endpointName = "PostPaymentMethods"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_methods"
  , endpointTable = "stripe_post_payment_methods"
  }

-- | Create a PaymentMethod
postpaymentmethods :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethods env call = runStripeRequest env postpaymentmethodsEndpoint call

getpaymentmethodspaymentmethodEndpoint :: StripeEndpoint
getpaymentmethodspaymentmethodEndpoint = StripeEndpoint
  { endpointResource = "payment_methods"
  , endpointName = "GetPaymentMethodsPaymentMethod"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_methods/{payment_method}"
  , endpointTable = "stripe_get_payment_methods_payment_method"
  }

-- | Retrieve a PaymentMethod
getpaymentmethodspaymentmethod :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentmethodspaymentmethod env call = runStripeRequest env getpaymentmethodspaymentmethodEndpoint call

postpaymentmethodspaymentmethodEndpoint :: StripeEndpoint
postpaymentmethodspaymentmethodEndpoint = StripeEndpoint
  { endpointResource = "payment_methods"
  , endpointName = "PostPaymentMethodsPaymentMethod"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_methods/{payment_method}"
  , endpointTable = "stripe_post_payment_methods_payment_method"
  }

-- | Update a PaymentMethod
postpaymentmethodspaymentmethod :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethodspaymentmethod env call = runStripeRequest env postpaymentmethodspaymentmethodEndpoint call

postpaymentmethodspaymentmethodattachEndpoint :: StripeEndpoint
postpaymentmethodspaymentmethodattachEndpoint = StripeEndpoint
  { endpointResource = "payment_methods"
  , endpointName = "PostPaymentMethodsPaymentMethodAttach"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_methods/{payment_method}/attach"
  , endpointTable = "stripe_post_payment_methods_payment_method_attach"
  }

-- | Attach a PaymentMethod to a Customer
postpaymentmethodspaymentmethodattach :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethodspaymentmethodattach env call = runStripeRequest env postpaymentmethodspaymentmethodattachEndpoint call

postpaymentmethodspaymentmethoddetachEndpoint :: StripeEndpoint
postpaymentmethodspaymentmethoddetachEndpoint = StripeEndpoint
  { endpointResource = "payment_methods"
  , endpointName = "PostPaymentMethodsPaymentMethodDetach"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_methods/{payment_method}/detach"
  , endpointTable = "stripe_post_payment_methods_payment_method_detach"
  }

-- | Detach a PaymentMethod from a Customer
postpaymentmethodspaymentmethoddetach :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethodspaymentmethoddetach env call = runStripeRequest env postpaymentmethodspaymentmethoddetachEndpoint call

paymentMethodsEndpoints :: [StripeEndpoint]
paymentMethodsEndpoints =
  [ getpaymentmethodsEndpoint
  , postpaymentmethodsEndpoint
  , getpaymentmethodspaymentmethodEndpoint
  , postpaymentmethodspaymentmethodEndpoint
  , postpaymentmethodspaymentmethodattachEndpoint
  , postpaymentmethodspaymentmethoddetachEndpoint
  ]

paymentMethodsEndpointMap :: [(Text, StripeEndpoint)]
paymentMethodsEndpointMap =
  [ ("GetPaymentMethods", getpaymentmethodsEndpoint)
  , ("PostPaymentMethods", postpaymentmethodsEndpoint)
  , ("GetPaymentMethodsPaymentMethod", getpaymentmethodspaymentmethodEndpoint)
  , ("PostPaymentMethodsPaymentMethod", postpaymentmethodspaymentmethodEndpoint)
  , ("PostPaymentMethodsPaymentMethodAttach", postpaymentmethodspaymentmethodattachEndpoint)
  , ("PostPaymentMethodsPaymentMethodDetach", postpaymentmethodspaymentmethoddetachEndpoint)
  ]
