{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.PaymentMethodDomains
  ( getpaymentmethoddomains
  , postpaymentmethoddomains
  , getpaymentmethoddomainspaymentmethoddomain
  , postpaymentmethoddomainspaymentmethoddomain
  , postpaymentmethoddomainspaymentmethoddomainvalidate
  , paymentMethodDomainsEndpoints
  , paymentMethodDomainsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpaymentmethoddomainsEndpoint :: StripeEndpoint
getpaymentmethoddomainsEndpoint = StripeEndpoint
  { endpointResource = "payment_method_domains"
  , endpointName = "GetPaymentMethodDomains"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_method_domains"
  , endpointTable = "stripe_get_payment_method_domains"
  }

-- | List payment method domains
getpaymentmethoddomains :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentmethoddomains env call = runStripeRequest env getpaymentmethoddomainsEndpoint call

postpaymentmethoddomainsEndpoint :: StripeEndpoint
postpaymentmethoddomainsEndpoint = StripeEndpoint
  { endpointResource = "payment_method_domains"
  , endpointName = "PostPaymentMethodDomains"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_method_domains"
  , endpointTable = "stripe_post_payment_method_domains"
  }

-- | Create a payment method domain
postpaymentmethoddomains :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethoddomains env call = runStripeRequest env postpaymentmethoddomainsEndpoint call

getpaymentmethoddomainspaymentmethoddomainEndpoint :: StripeEndpoint
getpaymentmethoddomainspaymentmethoddomainEndpoint = StripeEndpoint
  { endpointResource = "payment_method_domains"
  , endpointName = "GetPaymentMethodDomainsPaymentMethodDomain"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_method_domains/{payment_method_domain}"
  , endpointTable = "stripe_get_payment_method_domains_payment_method_domain"
  }

-- | Retrieve a payment method domain
getpaymentmethoddomainspaymentmethoddomain :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentmethoddomainspaymentmethoddomain env call = runStripeRequest env getpaymentmethoddomainspaymentmethoddomainEndpoint call

postpaymentmethoddomainspaymentmethoddomainEndpoint :: StripeEndpoint
postpaymentmethoddomainspaymentmethoddomainEndpoint = StripeEndpoint
  { endpointResource = "payment_method_domains"
  , endpointName = "PostPaymentMethodDomainsPaymentMethodDomain"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_method_domains/{payment_method_domain}"
  , endpointTable = "stripe_post_payment_method_domains_payment_method_domain"
  }

-- | Update a payment method domain
postpaymentmethoddomainspaymentmethoddomain :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethoddomainspaymentmethoddomain env call = runStripeRequest env postpaymentmethoddomainspaymentmethoddomainEndpoint call

postpaymentmethoddomainspaymentmethoddomainvalidateEndpoint :: StripeEndpoint
postpaymentmethoddomainspaymentmethoddomainvalidateEndpoint = StripeEndpoint
  { endpointResource = "payment_method_domains"
  , endpointName = "PostPaymentMethodDomainsPaymentMethodDomainValidate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_method_domains/{payment_method_domain}/validate"
  , endpointTable = "stripe_post_payment_method_domains_payment_method_domain_validate"
  }

-- | Validate an existing payment method domain
postpaymentmethoddomainspaymentmethoddomainvalidate :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentmethoddomainspaymentmethoddomainvalidate env call = runStripeRequest env postpaymentmethoddomainspaymentmethoddomainvalidateEndpoint call

paymentMethodDomainsEndpoints :: [StripeEndpoint]
paymentMethodDomainsEndpoints =
  [ getpaymentmethoddomainsEndpoint
  , postpaymentmethoddomainsEndpoint
  , getpaymentmethoddomainspaymentmethoddomainEndpoint
  , postpaymentmethoddomainspaymentmethoddomainEndpoint
  , postpaymentmethoddomainspaymentmethoddomainvalidateEndpoint
  ]

paymentMethodDomainsEndpointMap :: [(Text, StripeEndpoint)]
paymentMethodDomainsEndpointMap =
  [ ("GetPaymentMethodDomains", getpaymentmethoddomainsEndpoint)
  , ("PostPaymentMethodDomains", postpaymentmethoddomainsEndpoint)
  , ("GetPaymentMethodDomainsPaymentMethodDomain", getpaymentmethoddomainspaymentmethoddomainEndpoint)
  , ("PostPaymentMethodDomainsPaymentMethodDomain", postpaymentmethoddomainspaymentmethoddomainEndpoint)
  , ("PostPaymentMethodDomainsPaymentMethodDomainValidate", postpaymentmethoddomainspaymentmethoddomainvalidateEndpoint)
  ]
