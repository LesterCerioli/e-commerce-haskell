{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Climate
  ( getclimateorders
  , postclimateorders
  , getclimateordersorder
  , postclimateordersorder
  , postclimateordersordercancel
  , getclimateproducts
  , getclimateproductsproduct
  , getclimatesuppliers
  , getclimatesupplierssupplier
  , climateEndpoints
  , climateEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getclimateordersEndpoint :: StripeEndpoint
getclimateordersEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "GetClimateOrders"
  , endpointMethod = "GET"
  , endpointPath = "/v1/climate/orders"
  , endpointTable = "stripe_get_climate_orders"
  }

-- | List orders
getclimateorders :: AppEnv -> StripeCall -> IO (Either Text Value)
getclimateorders env call = runStripeRequest env getclimateordersEndpoint call

postclimateordersEndpoint :: StripeEndpoint
postclimateordersEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "PostClimateOrders"
  , endpointMethod = "POST"
  , endpointPath = "/v1/climate/orders"
  , endpointTable = "stripe_post_climate_orders"
  }

-- | Create an order
postclimateorders :: AppEnv -> StripeCall -> IO (Either Text Value)
postclimateorders env call = runStripeRequest env postclimateordersEndpoint call

getclimateordersorderEndpoint :: StripeEndpoint
getclimateordersorderEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "GetClimateOrdersOrder"
  , endpointMethod = "GET"
  , endpointPath = "/v1/climate/orders/{order}"
  , endpointTable = "stripe_get_climate_orders_order"
  }

-- | Retrieve an order
getclimateordersorder :: AppEnv -> StripeCall -> IO (Either Text Value)
getclimateordersorder env call = runStripeRequest env getclimateordersorderEndpoint call

postclimateordersorderEndpoint :: StripeEndpoint
postclimateordersorderEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "PostClimateOrdersOrder"
  , endpointMethod = "POST"
  , endpointPath = "/v1/climate/orders/{order}"
  , endpointTable = "stripe_post_climate_orders_order"
  }

-- | Update an order
postclimateordersorder :: AppEnv -> StripeCall -> IO (Either Text Value)
postclimateordersorder env call = runStripeRequest env postclimateordersorderEndpoint call

postclimateordersordercancelEndpoint :: StripeEndpoint
postclimateordersordercancelEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "PostClimateOrdersOrderCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/climate/orders/{order}/cancel"
  , endpointTable = "stripe_post_climate_orders_order_cancel"
  }

-- | Cancel an order
postclimateordersordercancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postclimateordersordercancel env call = runStripeRequest env postclimateordersordercancelEndpoint call

getclimateproductsEndpoint :: StripeEndpoint
getclimateproductsEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "GetClimateProducts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/climate/products"
  , endpointTable = "stripe_get_climate_products"
  }

-- | List products
getclimateproducts :: AppEnv -> StripeCall -> IO (Either Text Value)
getclimateproducts env call = runStripeRequest env getclimateproductsEndpoint call

getclimateproductsproductEndpoint :: StripeEndpoint
getclimateproductsproductEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "GetClimateProductsProduct"
  , endpointMethod = "GET"
  , endpointPath = "/v1/climate/products/{product}"
  , endpointTable = "stripe_get_climate_products_product"
  }

-- | Retrieve a product
getclimateproductsproduct :: AppEnv -> StripeCall -> IO (Either Text Value)
getclimateproductsproduct env call = runStripeRequest env getclimateproductsproductEndpoint call

getclimatesuppliersEndpoint :: StripeEndpoint
getclimatesuppliersEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "GetClimateSuppliers"
  , endpointMethod = "GET"
  , endpointPath = "/v1/climate/suppliers"
  , endpointTable = "stripe_get_climate_suppliers"
  }

-- | List suppliers
getclimatesuppliers :: AppEnv -> StripeCall -> IO (Either Text Value)
getclimatesuppliers env call = runStripeRequest env getclimatesuppliersEndpoint call

getclimatesupplierssupplierEndpoint :: StripeEndpoint
getclimatesupplierssupplierEndpoint = StripeEndpoint
  { endpointResource = "climate"
  , endpointName = "GetClimateSuppliersSupplier"
  , endpointMethod = "GET"
  , endpointPath = "/v1/climate/suppliers/{supplier}"
  , endpointTable = "stripe_get_climate_suppliers_supplier"
  }

-- | Retrieve a supplier
getclimatesupplierssupplier :: AppEnv -> StripeCall -> IO (Either Text Value)
getclimatesupplierssupplier env call = runStripeRequest env getclimatesupplierssupplierEndpoint call

climateEndpoints :: [StripeEndpoint]
climateEndpoints =
  [ getclimateordersEndpoint
  , postclimateordersEndpoint
  , getclimateordersorderEndpoint
  , postclimateordersorderEndpoint
  , postclimateordersordercancelEndpoint
  , getclimateproductsEndpoint
  , getclimateproductsproductEndpoint
  , getclimatesuppliersEndpoint
  , getclimatesupplierssupplierEndpoint
  ]

climateEndpointMap :: [(Text, StripeEndpoint)]
climateEndpointMap =
  [ ("GetClimateOrders", getclimateordersEndpoint)
  , ("PostClimateOrders", postclimateordersEndpoint)
  , ("GetClimateOrdersOrder", getclimateordersorderEndpoint)
  , ("PostClimateOrdersOrder", postclimateordersorderEndpoint)
  , ("PostClimateOrdersOrderCancel", postclimateordersordercancelEndpoint)
  , ("GetClimateProducts", getclimateproductsEndpoint)
  , ("GetClimateProductsProduct", getclimateproductsproductEndpoint)
  , ("GetClimateSuppliers", getclimatesuppliersEndpoint)
  , ("GetClimateSuppliersSupplier", getclimatesupplierssupplierEndpoint)
  ]
