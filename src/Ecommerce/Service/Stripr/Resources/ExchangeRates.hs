{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.ExchangeRates
  ( getexchangerates
  , getexchangeratesrateid
  , exchangeRatesEndpoints
  , exchangeRatesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getexchangeratesEndpoint :: StripeEndpoint
getexchangeratesEndpoint = StripeEndpoint
  { endpointResource = "exchange_rates"
  , endpointName = "GetExchangeRates"
  , endpointMethod = "GET"
  , endpointPath = "/v1/exchange_rates"
  , endpointTable = "stripe_get_exchange_rates"
  }

-- | List all exchange rates
getexchangerates :: AppEnv -> StripeCall -> IO (Either Text Value)
getexchangerates env call = runStripeRequest env getexchangeratesEndpoint call

getexchangeratesrateidEndpoint :: StripeEndpoint
getexchangeratesrateidEndpoint = StripeEndpoint
  { endpointResource = "exchange_rates"
  , endpointName = "GetExchangeRatesRateId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/exchange_rates/{rate_id}"
  , endpointTable = "stripe_get_exchange_rates_rate_id"
  }

-- | Retrieve an exchange rate
getexchangeratesrateid :: AppEnv -> StripeCall -> IO (Either Text Value)
getexchangeratesrateid env call = runStripeRequest env getexchangeratesrateidEndpoint call

exchangeRatesEndpoints :: [StripeEndpoint]
exchangeRatesEndpoints =
  [ getexchangeratesEndpoint
  , getexchangeratesrateidEndpoint
  ]

exchangeRatesEndpointMap :: [(Text, StripeEndpoint)]
exchangeRatesEndpointMap =
  [ ("GetExchangeRates", getexchangeratesEndpoint)
  , ("GetExchangeRatesRateId", getexchangeratesrateidEndpoint)
  ]
