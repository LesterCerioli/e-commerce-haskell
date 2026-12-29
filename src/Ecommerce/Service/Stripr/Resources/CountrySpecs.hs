{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.CountrySpecs
  ( getcountryspecs
  , getcountryspecscountry
  , countrySpecsEndpoints
  , countrySpecsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getcountryspecsEndpoint :: StripeEndpoint
getcountryspecsEndpoint = StripeEndpoint
  { endpointResource = "country_specs"
  , endpointName = "GetCountrySpecs"
  , endpointMethod = "GET"
  , endpointPath = "/v1/country_specs"
  , endpointTable = "stripe_get_country_specs"
  }

-- | List Country Specs
getcountryspecs :: AppEnv -> StripeCall -> IO (Either Text Value)
getcountryspecs env call = runStripeRequest env getcountryspecsEndpoint call

getcountryspecscountryEndpoint :: StripeEndpoint
getcountryspecscountryEndpoint = StripeEndpoint
  { endpointResource = "country_specs"
  , endpointName = "GetCountrySpecsCountry"
  , endpointMethod = "GET"
  , endpointPath = "/v1/country_specs/{country}"
  , endpointTable = "stripe_get_country_specs_country"
  }

-- | Retrieve a Country Spec
getcountryspecscountry :: AppEnv -> StripeCall -> IO (Either Text Value)
getcountryspecscountry env call = runStripeRequest env getcountryspecscountryEndpoint call

countrySpecsEndpoints :: [StripeEndpoint]
countrySpecsEndpoints =
  [ getcountryspecsEndpoint
  , getcountryspecscountryEndpoint
  ]

countrySpecsEndpointMap :: [(Text, StripeEndpoint)]
countrySpecsEndpointMap =
  [ ("GetCountrySpecs", getcountryspecsEndpoint)
  , ("GetCountrySpecsCountry", getcountryspecscountryEndpoint)
  ]
