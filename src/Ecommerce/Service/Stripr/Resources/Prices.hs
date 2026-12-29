{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Prices
  ( getprices
  , postprices
  , getpricessearch
  , getpricesprice
  , postpricesprice
  , pricesEndpoints
  , pricesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpricesEndpoint :: StripeEndpoint
getpricesEndpoint = StripeEndpoint
  { endpointResource = "prices"
  , endpointName = "GetPrices"
  , endpointMethod = "GET"
  , endpointPath = "/v1/prices"
  , endpointTable = "stripe_get_prices"
  }

-- | List all prices
getprices :: AppEnv -> StripeCall -> IO (Either Text Value)
getprices env call = runStripeRequest env getpricesEndpoint call

postpricesEndpoint :: StripeEndpoint
postpricesEndpoint = StripeEndpoint
  { endpointResource = "prices"
  , endpointName = "PostPrices"
  , endpointMethod = "POST"
  , endpointPath = "/v1/prices"
  , endpointTable = "stripe_post_prices"
  }

-- | Create a price
postprices :: AppEnv -> StripeCall -> IO (Either Text Value)
postprices env call = runStripeRequest env postpricesEndpoint call

getpricessearchEndpoint :: StripeEndpoint
getpricessearchEndpoint = StripeEndpoint
  { endpointResource = "prices"
  , endpointName = "GetPricesSearch"
  , endpointMethod = "GET"
  , endpointPath = "/v1/prices/search"
  , endpointTable = "stripe_get_prices_search"
  }

-- | Search prices
getpricessearch :: AppEnv -> StripeCall -> IO (Either Text Value)
getpricessearch env call = runStripeRequest env getpricessearchEndpoint call

getpricespriceEndpoint :: StripeEndpoint
getpricespriceEndpoint = StripeEndpoint
  { endpointResource = "prices"
  , endpointName = "GetPricesPrice"
  , endpointMethod = "GET"
  , endpointPath = "/v1/prices/{price}"
  , endpointTable = "stripe_get_prices_price"
  }

-- | Retrieve a price
getpricesprice :: AppEnv -> StripeCall -> IO (Either Text Value)
getpricesprice env call = runStripeRequest env getpricespriceEndpoint call

postpricespriceEndpoint :: StripeEndpoint
postpricespriceEndpoint = StripeEndpoint
  { endpointResource = "prices"
  , endpointName = "PostPricesPrice"
  , endpointMethod = "POST"
  , endpointPath = "/v1/prices/{price}"
  , endpointTable = "stripe_post_prices_price"
  }

-- | Update a price
postpricesprice :: AppEnv -> StripeCall -> IO (Either Text Value)
postpricesprice env call = runStripeRequest env postpricespriceEndpoint call

pricesEndpoints :: [StripeEndpoint]
pricesEndpoints =
  [ getpricesEndpoint
  , postpricesEndpoint
  , getpricessearchEndpoint
  , getpricespriceEndpoint
  , postpricespriceEndpoint
  ]

pricesEndpointMap :: [(Text, StripeEndpoint)]
pricesEndpointMap =
  [ ("GetPrices", getpricesEndpoint)
  , ("PostPrices", postpricesEndpoint)
  , ("GetPricesSearch", getpricessearchEndpoint)
  , ("GetPricesPrice", getpricespriceEndpoint)
  , ("PostPricesPrice", postpricespriceEndpoint)
  ]
