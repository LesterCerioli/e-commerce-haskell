{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.PaymentMethodConfigurations
  ( getpaymentmethodconfigurations
  , postpaymentmethodconfigurations
  , getpaymentmethodconfigurationsconfiguration
  , postpaymentmethodconfigurationsconfiguration
  , paymentMethodConfigurationsEndpoints
  , paymentMethodConfigurationsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpaymentmethodconfigurationsEndpoint :: StripeEndpoint
getpaymentmethodconfigurationsEndpoint = StripeEndpoint
  { endpointResource = "payment_method_configurations"
  , endpointName = "GetPaymentMethodConfigurations"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_method_configurations"
  , endpointTable = "stripe_get_payment_method_configurations"
  }

-- | List payment method configurations
getpaymentmethodconfigurations :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentmethodconfigurations env call = runStripeRequest env getpaymentmethodconfigurationsEndpoint call

postpaymentmethodconfigurationsEndpoint :: StripeEndpoint
postpaymentmethodconfigurationsEndpoint = StripeEndpoint
  { endpointResource = "payment_method_configurations"
  , endpointName = "PostPaymentMethodConfigurations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_method_configurations"
  , endpointTable = "stripe_post_payment_method_configurations"
  }

-- | Create a payment method configuration
postpaymentmethodconfigurations :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethodconfigurations env call = runStripeRequest env postpaymentmethodconfigurationsEndpoint call

getpaymentmethodconfigurationsconfigurationEndpoint :: StripeEndpoint
getpaymentmethodconfigurationsconfigurationEndpoint = StripeEndpoint
  { endpointResource = "payment_method_configurations"
  , endpointName = "GetPaymentMethodConfigurationsConfiguration"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_method_configurations/{configuration}"
  , endpointTable = "stripe_get_payment_method_configurations_configuration"
  }

-- | Retrieve payment method configuration
getpaymentmethodconfigurationsconfiguration :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentmethodconfigurationsconfiguration env call = runStripeRequest env getpaymentmethodconfigurationsconfigurationEndpoint call

postpaymentmethodconfigurationsconfigurationEndpoint :: StripeEndpoint
postpaymentmethodconfigurationsconfigurationEndpoint = StripeEndpoint
  { endpointResource = "payment_method_configurations"
  , endpointName = "PostPaymentMethodConfigurationsConfiguration"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_method_configurations/{configuration}"
  , endpointTable = "stripe_post_payment_method_configurations_configuration"
  }

-- | Update payment method configuration
postpaymentmethodconfigurationsconfiguration :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethodconfigurationsconfiguration env call = runStripeRequest env postpaymentmethodconfigurationsconfigurationEndpoint call

paymentMethodConfigurationsEndpoints :: [StripeEndpoint]
paymentMethodConfigurationsEndpoints =
  [ getpaymentmethodconfigurationsEndpoint
  , postpaymentmethodconfigurationsEndpoint
  , getpaymentmethodconfigurationsconfigurationEndpoint
  , postpaymentmethodconfigurationsconfigurationEndpoint
  ]

paymentMethodConfigurationsEndpointMap :: [(Text, StripeEndpoint)]
paymentMethodConfigurationsEndpointMap =
  [ ("GetPaymentMethodConfigurations", getpaymentmethodconfigurationsEndpoint)
  , ("PostPaymentMethodConfigurations", postpaymentmethodconfigurationsEndpoint)
  , ("GetPaymentMethodConfigurationsConfiguration", getpaymentmethodconfigurationsconfigurationEndpoint)
  , ("PostPaymentMethodConfigurationsConfiguration", postpaymentmethodconfigurationsconfigurationEndpoint)
  ]
