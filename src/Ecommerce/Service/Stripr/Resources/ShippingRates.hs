{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.ShippingRates
  ( getshippingrates
  , postshippingrates
  , getshippingratesshippingratetoken
  , postshippingratesshippingratetoken
  , shippingRatesEndpoints
  , shippingRatesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getshippingratesEndpoint :: StripeEndpoint
getshippingratesEndpoint = StripeEndpoint
  { endpointResource = "shipping_rates"
  , endpointName = "GetShippingRates"
  , endpointMethod = "GET"
  , endpointPath = "/v1/shipping_rates"
  , endpointTable = "stripe_get_shipping_rates"
  }

-- | List all shipping rates
getshippingrates :: AppEnv -> StripeCall -> IO (Either Text Value)
getshippingrates env call = runStripeRequest env getshippingratesEndpoint call

postshippingratesEndpoint :: StripeEndpoint
postshippingratesEndpoint = StripeEndpoint
  { endpointResource = "shipping_rates"
  , endpointName = "PostShippingRates"
  , endpointMethod = "POST"
  , endpointPath = "/v1/shipping_rates"
  , endpointTable = "stripe_post_shipping_rates"
  }

-- | Create a shipping rate
postshippingrates :: AppEnv -> StripeCall -> IO (Either Text Value)
postshippingrates env call = runStripeRequest env postshippingratesEndpoint call

getshippingratesshippingratetokenEndpoint :: StripeEndpoint
getshippingratesshippingratetokenEndpoint = StripeEndpoint
  { endpointResource = "shipping_rates"
  , endpointName = "GetShippingRatesShippingRateToken"
  , endpointMethod = "GET"
  , endpointPath = "/v1/shipping_rates/{shipping_rate_token}"
  , endpointTable = "stripe_get_shipping_rates_shipping_rate_token"
  }

-- | Retrieve a shipping rate
getshippingratesshippingratetoken :: AppEnv -> StripeCall -> IO (Either Text Value)
getshippingratesshippingratetoken env call = runStripeRequest env getshippingratesshippingratetokenEndpoint call

postshippingratesshippingratetokenEndpoint :: StripeEndpoint
postshippingratesshippingratetokenEndpoint = StripeEndpoint
  { endpointResource = "shipping_rates"
  , endpointName = "PostShippingRatesShippingRateToken"
  , endpointMethod = "POST"
  , endpointPath = "/v1/shipping_rates/{shipping_rate_token}"
  , endpointTable = "stripe_post_shipping_rates_shipping_rate_token"
  }

-- | Update a shipping rate
postshippingratesshippingratetoken :: AppEnv -> StripeCall -> IO (Either Text Value)
postshippingratesshippingratetoken env call = runStripeRequest env postshippingratesshippingratetokenEndpoint call

shippingRatesEndpoints :: [StripeEndpoint]
shippingRatesEndpoints =
  [ getshippingratesEndpoint
  , postshippingratesEndpoint
  , getshippingratesshippingratetokenEndpoint
  , postshippingratesshippingratetokenEndpoint
  ]

shippingRatesEndpointMap :: [(Text, StripeEndpoint)]
shippingRatesEndpointMap =
  [ ("GetShippingRates", getshippingratesEndpoint)
  , ("PostShippingRates", postshippingratesEndpoint)
  , ("GetShippingRatesShippingRateToken", getshippingratesshippingratetokenEndpoint)
  , ("PostShippingRatesShippingRateToken", postshippingratesshippingratetokenEndpoint)
  ]
