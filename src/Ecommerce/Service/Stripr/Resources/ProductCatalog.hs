{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.ProductCatalog
  ( getproductcatalogtrialoffers
  , postproductcatalogtrialoffers
  , getproductcatalogtrialoffersid
  , postproductcatalogtrialoffersid
  , productCatalogEndpoints
  , productCatalogEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getproductcatalogtrialoffersEndpoint :: StripeEndpoint
getproductcatalogtrialoffersEndpoint = StripeEndpoint
  { endpointResource = "product_catalog"
  , endpointName = "GetProductCatalogTrialOffers"
  , endpointMethod = "GET"
  , endpointPath = "/v1/product_catalog/trial_offers"
  , endpointTable = "stripe_get_product_catalog_trial_offers"
  }

-- | List trial offers
getproductcatalogtrialoffers :: AppEnv -> StripeCall -> IO (Either Text Value)
getproductcatalogtrialoffers env call = runStripeRequest env getproductcatalogtrialoffersEndpoint call

postproductcatalogtrialoffersEndpoint :: StripeEndpoint
postproductcatalogtrialoffersEndpoint = StripeEndpoint
  { endpointResource = "product_catalog"
  , endpointName = "PostProductCatalogTrialOffers"
  , endpointMethod = "POST"
  , endpointPath = "/v1/product_catalog/trial_offers"
  , endpointTable = "stripe_post_product_catalog_trial_offers"
  }

-- | Create a trial offer
postproductcatalogtrialoffers :: AppEnv -> StripeCall -> IO (Either Text Value)
postproductcatalogtrialoffers env call = runStripeRequest env postproductcatalogtrialoffersEndpoint call

getproductcatalogtrialoffersidEndpoint :: StripeEndpoint
getproductcatalogtrialoffersidEndpoint = StripeEndpoint
  { endpointResource = "product_catalog"
  , endpointName = "GetProductCatalogTrialOffersId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/product_catalog/trial_offers/{id}"
  , endpointTable = "stripe_get_product_catalog_trial_offers_id"
  }

-- | Retrieve a trial offer
getproductcatalogtrialoffersid :: AppEnv -> StripeCall -> IO (Either Text Value)
getproductcatalogtrialoffersid env call = runStripeRequest env getproductcatalogtrialoffersidEndpoint call

postproductcatalogtrialoffersidEndpoint :: StripeEndpoint
postproductcatalogtrialoffersidEndpoint = StripeEndpoint
  { endpointResource = "product_catalog"
  , endpointName = "PostProductCatalogTrialOffersId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/product_catalog/trial_offers/{id}"
  , endpointTable = "stripe_post_product_catalog_trial_offers_id"
  }

-- | Update a trial offer
postproductcatalogtrialoffersid :: AppEnv -> StripeCall -> IO (Either Text Value)
postproductcatalogtrialoffersid env call = runStripeRequest env postproductcatalogtrialoffersidEndpoint call

productCatalogEndpoints :: [StripeEndpoint]
productCatalogEndpoints =
  [ getproductcatalogtrialoffersEndpoint
  , postproductcatalogtrialoffersEndpoint
  , getproductcatalogtrialoffersidEndpoint
  , postproductcatalogtrialoffersidEndpoint
  ]

productCatalogEndpointMap :: [(Text, StripeEndpoint)]
productCatalogEndpointMap =
  [ ("GetProductCatalogTrialOffers", getproductcatalogtrialoffersEndpoint)
  , ("PostProductCatalogTrialOffers", postproductcatalogtrialoffersEndpoint)
  , ("GetProductCatalogTrialOffersId", getproductcatalogtrialoffersidEndpoint)
  , ("PostProductCatalogTrialOffersId", postproductcatalogtrialoffersidEndpoint)
  ]
