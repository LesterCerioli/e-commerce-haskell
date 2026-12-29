{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Products
  ( getproducts
  , postproducts
  , getproductssearch
  , deleteproductsid
  , getproductsid
  , postproductsid
  , getproductsproductfeatures
  , postproductsproductfeatures
  , deleteproductsproductfeaturesid
  , getproductsproductfeaturesid
  , productsEndpoints
  , productsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getproductsEndpoint :: StripeEndpoint
getproductsEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "GetProducts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/products"
  , endpointTable = "stripe_get_products"
  }

-- | List all products
getproducts :: AppEnv -> StripeCall -> IO (Either Text Value)
getproducts env call = runStripeRequest env getproductsEndpoint call

postproductsEndpoint :: StripeEndpoint
postproductsEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "PostProducts"
  , endpointMethod = "POST"
  , endpointPath = "/v1/products"
  , endpointTable = "stripe_post_products"
  }

-- | Create a product
postproducts :: AppEnv -> StripeCall -> IO (Either Text Value)
postproducts env call = runStripeRequest env postproductsEndpoint call

getproductssearchEndpoint :: StripeEndpoint
getproductssearchEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "GetProductsSearch"
  , endpointMethod = "GET"
  , endpointPath = "/v1/products/search"
  , endpointTable = "stripe_get_products_search"
  }

-- | Search products
getproductssearch :: AppEnv -> StripeCall -> IO (Either Text Value)
getproductssearch env call = runStripeRequest env getproductssearchEndpoint call

deleteproductsidEndpoint :: StripeEndpoint
deleteproductsidEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "DeleteProductsId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/products/{id}"
  , endpointTable = "stripe_delete_products_id"
  }

-- | Delete a product
deleteproductsid :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteproductsid env call = runStripeRequest env deleteproductsidEndpoint call

getproductsidEndpoint :: StripeEndpoint
getproductsidEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "GetProductsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/products/{id}"
  , endpointTable = "stripe_get_products_id"
  }

-- | Retrieve a product
getproductsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getproductsid env call = runStripeRequest env getproductsidEndpoint call

postproductsidEndpoint :: StripeEndpoint
postproductsidEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "PostProductsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/products/{id}"
  , endpointTable = "stripe_post_products_id"
  }

-- | Update a product
postproductsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postproductsid env call = runStripeRequest env postproductsidEndpoint call

getproductsproductfeaturesEndpoint :: StripeEndpoint
getproductsproductfeaturesEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "GetProductsProductFeatures"
  , endpointMethod = "GET"
  , endpointPath = "/v1/products/{product}/features"
  , endpointTable = "stripe_get_products_product_features"
  }

-- | List all features attached to a product
getproductsproductfeatures :: AppEnv -> StripeCall -> IO (Either Text Value)
getproductsproductfeatures env call = runStripeRequest env getproductsproductfeaturesEndpoint call

postproductsproductfeaturesEndpoint :: StripeEndpoint
postproductsproductfeaturesEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "PostProductsProductFeatures"
  , endpointMethod = "POST"
  , endpointPath = "/v1/products/{product}/features"
  , endpointTable = "stripe_post_products_product_features"
  }

-- | Attach a feature to a product
postproductsproductfeatures :: AppEnv -> StripeCall -> IO (Either Text Value)
postproductsproductfeatures env call = runStripeRequest env postproductsproductfeaturesEndpoint call

deleteproductsproductfeaturesidEndpoint :: StripeEndpoint
deleteproductsproductfeaturesidEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "DeleteProductsProductFeaturesId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/products/{product}/features/{id}"
  , endpointTable = "stripe_delete_products_product_features_id"
  }

-- | Remove a feature from a product
deleteproductsproductfeaturesid :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteproductsproductfeaturesid env call = runStripeRequest env deleteproductsproductfeaturesidEndpoint call

getproductsproductfeaturesidEndpoint :: StripeEndpoint
getproductsproductfeaturesidEndpoint = StripeEndpoint
  { endpointResource = "products"
  , endpointName = "GetProductsProductFeaturesId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/products/{product}/features/{id}"
  , endpointTable = "stripe_get_products_product_features_id"
  }

-- | Retrieve a product_feature
getproductsproductfeaturesid :: AppEnv -> StripeCall -> IO (Either Text Value)
getproductsproductfeaturesid env call = runStripeRequest env getproductsproductfeaturesidEndpoint call

productsEndpoints :: [StripeEndpoint]
productsEndpoints =
  [ getproductsEndpoint
  , postproductsEndpoint
  , getproductssearchEndpoint
  , deleteproductsidEndpoint
  , getproductsidEndpoint
  , postproductsidEndpoint
  , getproductsproductfeaturesEndpoint
  , postproductsproductfeaturesEndpoint
  , deleteproductsproductfeaturesidEndpoint
  , getproductsproductfeaturesidEndpoint
  ]

productsEndpointMap :: [(Text, StripeEndpoint)]
productsEndpointMap =
  [ ("GetProducts", getproductsEndpoint)
  , ("PostProducts", postproductsEndpoint)
  , ("GetProductsSearch", getproductssearchEndpoint)
  , ("DeleteProductsId", deleteproductsidEndpoint)
  , ("GetProductsId", getproductsidEndpoint)
  , ("PostProductsId", postproductsidEndpoint)
  , ("GetProductsProductFeatures", getproductsproductfeaturesEndpoint)
  , ("PostProductsProductFeatures", postproductsproductfeaturesEndpoint)
  , ("DeleteProductsProductFeaturesId", deleteproductsproductfeaturesidEndpoint)
  , ("GetProductsProductFeaturesId", getproductsproductfeaturesidEndpoint)
  ]
