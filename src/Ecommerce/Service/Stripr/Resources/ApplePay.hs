{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.ApplePay
  ( getapplepaydomains
  , postapplepaydomains
  , deleteapplepaydomainsdomain
  , getapplepaydomainsdomain
  , applePayEndpoints
  , applePayEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getapplepaydomainsEndpoint :: StripeEndpoint
getapplepaydomainsEndpoint = StripeEndpoint
  { endpointResource = "apple_pay"
  , endpointName = "GetApplePayDomains"
  , endpointMethod = "GET"
  , endpointPath = "/v1/apple_pay/domains"
  , endpointTable = "stripe_get_apple_pay_domains"
  }

getapplepaydomains :: AppEnv -> StripeCall -> IO (Either Text Value)
getapplepaydomains env call = runStripeRequest env getapplepaydomainsEndpoint call

postapplepaydomainsEndpoint :: StripeEndpoint
postapplepaydomainsEndpoint = StripeEndpoint
  { endpointResource = "apple_pay"
  , endpointName = "PostApplePayDomains"
  , endpointMethod = "POST"
  , endpointPath = "/v1/apple_pay/domains"
  , endpointTable = "stripe_post_apple_pay_domains"
  }

postapplepaydomains :: AppEnv -> StripeCall -> IO (Either Text Value)
postapplepaydomains env call = runStripeRequest env postapplepaydomainsEndpoint call

deleteapplepaydomainsdomainEndpoint :: StripeEndpoint
deleteapplepaydomainsdomainEndpoint = StripeEndpoint
  { endpointResource = "apple_pay"
  , endpointName = "DeleteApplePayDomainsDomain"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/apple_pay/domains/{domain}"
  , endpointTable = "stripe_delete_apple_pay_domains_domain"
  }

deleteapplepaydomainsdomain :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteapplepaydomainsdomain env call = runStripeRequest env deleteapplepaydomainsdomainEndpoint call

getapplepaydomainsdomainEndpoint :: StripeEndpoint
getapplepaydomainsdomainEndpoint = StripeEndpoint
  { endpointResource = "apple_pay"
  , endpointName = "GetApplePayDomainsDomain"
  , endpointMethod = "GET"
  , endpointPath = "/v1/apple_pay/domains/{domain}"
  , endpointTable = "stripe_get_apple_pay_domains_domain"
  }

getapplepaydomainsdomain :: AppEnv -> StripeCall -> IO (Either Text Value)
getapplepaydomainsdomain env call = runStripeRequest env getapplepaydomainsdomainEndpoint call

applePayEndpoints :: [StripeEndpoint]
applePayEndpoints =
  [ getapplepaydomainsEndpoint
  , postapplepaydomainsEndpoint
  , deleteapplepaydomainsdomainEndpoint
  , getapplepaydomainsdomainEndpoint
  ]

applePayEndpointMap :: [(Text, StripeEndpoint)]
applePayEndpointMap =
  [ ("GetApplePayDomains", getapplepaydomainsEndpoint)
  , ("PostApplePayDomains", postapplepaydomainsEndpoint)
  , ("DeleteApplePayDomainsDomain", deleteapplepaydomainsdomainEndpoint)
  , ("GetApplePayDomainsDomain", getapplepaydomainsdomainEndpoint)
  ]
