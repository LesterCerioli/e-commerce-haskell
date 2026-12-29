{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.TaxIds
  ( gettaxids
  , posttaxids
  , deletetaxidsid
  , gettaxidsid
  , taxIdsEndpoints
  , taxIdsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

gettaxidsEndpoint :: StripeEndpoint
gettaxidsEndpoint = StripeEndpoint
  { endpointResource = "tax_ids"
  , endpointName = "GetTaxIds"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax_ids"
  , endpointTable = "stripe_get_tax_ids"
  }

-- | List all tax IDs
gettaxids :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxids env call = runStripeRequest env gettaxidsEndpoint call

posttaxidsEndpoint :: StripeEndpoint
posttaxidsEndpoint = StripeEndpoint
  { endpointResource = "tax_ids"
  , endpointName = "PostTaxIds"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax_ids"
  , endpointTable = "stripe_post_tax_ids"
  }

-- | Create a tax ID
posttaxids :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxids env call = runStripeRequest env posttaxidsEndpoint call

deletetaxidsidEndpoint :: StripeEndpoint
deletetaxidsidEndpoint = StripeEndpoint
  { endpointResource = "tax_ids"
  , endpointName = "DeleteTaxIdsId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/tax_ids/{id}"
  , endpointTable = "stripe_delete_tax_ids_id"
  }

-- | Delete a tax ID
deletetaxidsid :: AppEnv -> StripeCall -> IO (Either Text Value)
deletetaxidsid env call = runStripeRequest env deletetaxidsidEndpoint call

gettaxidsidEndpoint :: StripeEndpoint
gettaxidsidEndpoint = StripeEndpoint
  { endpointResource = "tax_ids"
  , endpointName = "GetTaxIdsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax_ids/{id}"
  , endpointTable = "stripe_get_tax_ids_id"
  }

-- | Retrieve a tax ID
gettaxidsid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxidsid env call = runStripeRequest env gettaxidsidEndpoint call

taxIdsEndpoints :: [StripeEndpoint]
taxIdsEndpoints =
  [ gettaxidsEndpoint
  , posttaxidsEndpoint
  , deletetaxidsidEndpoint
  , gettaxidsidEndpoint
  ]

taxIdsEndpointMap :: [(Text, StripeEndpoint)]
taxIdsEndpointMap =
  [ ("GetTaxIds", gettaxidsEndpoint)
  , ("PostTaxIds", posttaxidsEndpoint)
  , ("DeleteTaxIdsId", deletetaxidsidEndpoint)
  , ("GetTaxIdsId", gettaxidsidEndpoint)
  ]
