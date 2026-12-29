{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.TaxRates
  ( gettaxrates
  , posttaxrates
  , gettaxratestaxrate
  , posttaxratestaxrate
  , taxRatesEndpoints
  , taxRatesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

gettaxratesEndpoint :: StripeEndpoint
gettaxratesEndpoint = StripeEndpoint
  { endpointResource = "tax_rates"
  , endpointName = "GetTaxRates"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax_rates"
  , endpointTable = "stripe_get_tax_rates"
  }

-- | List all tax rates
gettaxrates :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxrates env call = runStripeRequest env gettaxratesEndpoint call

posttaxratesEndpoint :: StripeEndpoint
posttaxratesEndpoint = StripeEndpoint
  { endpointResource = "tax_rates"
  , endpointName = "PostTaxRates"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax_rates"
  , endpointTable = "stripe_post_tax_rates"
  }

-- | Create a tax rate
posttaxrates :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxrates env call = runStripeRequest env posttaxratesEndpoint call

gettaxratestaxrateEndpoint :: StripeEndpoint
gettaxratestaxrateEndpoint = StripeEndpoint
  { endpointResource = "tax_rates"
  , endpointName = "GetTaxRatesTaxRate"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax_rates/{tax_rate}"
  , endpointTable = "stripe_get_tax_rates_tax_rate"
  }

-- | Retrieve a tax rate
gettaxratestaxrate :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxratestaxrate env call = runStripeRequest env gettaxratestaxrateEndpoint call

posttaxratestaxrateEndpoint :: StripeEndpoint
posttaxratestaxrateEndpoint = StripeEndpoint
  { endpointResource = "tax_rates"
  , endpointName = "PostTaxRatesTaxRate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax_rates/{tax_rate}"
  , endpointTable = "stripe_post_tax_rates_tax_rate"
  }

-- | Update a tax rate
posttaxratestaxrate :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxratestaxrate env call = runStripeRequest env posttaxratestaxrateEndpoint call

taxRatesEndpoints :: [StripeEndpoint]
taxRatesEndpoints =
  [ gettaxratesEndpoint
  , posttaxratesEndpoint
  , gettaxratestaxrateEndpoint
  , posttaxratestaxrateEndpoint
  ]

taxRatesEndpointMap :: [(Text, StripeEndpoint)]
taxRatesEndpointMap =
  [ ("GetTaxRates", gettaxratesEndpoint)
  , ("PostTaxRates", posttaxratesEndpoint)
  , ("GetTaxRatesTaxRate", gettaxratestaxrateEndpoint)
  , ("PostTaxRatesTaxRate", posttaxratestaxrateEndpoint)
  ]
