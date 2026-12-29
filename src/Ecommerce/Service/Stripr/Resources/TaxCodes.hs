{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.TaxCodes
  ( gettaxcodes
  , gettaxcodesid
  , taxCodesEndpoints
  , taxCodesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

gettaxcodesEndpoint :: StripeEndpoint
gettaxcodesEndpoint = StripeEndpoint
  { endpointResource = "tax_codes"
  , endpointName = "GetTaxCodes"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax_codes"
  , endpointTable = "stripe_get_tax_codes"
  }

-- | List all tax codes
gettaxcodes :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxcodes env call = runStripeRequest env gettaxcodesEndpoint call

gettaxcodesidEndpoint :: StripeEndpoint
gettaxcodesidEndpoint = StripeEndpoint
  { endpointResource = "tax_codes"
  , endpointName = "GetTaxCodesId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax_codes/{id}"
  , endpointTable = "stripe_get_tax_codes_id"
  }

-- | Retrieve a tax code
gettaxcodesid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxcodesid env call = runStripeRequest env gettaxcodesidEndpoint call

taxCodesEndpoints :: [StripeEndpoint]
taxCodesEndpoints =
  [ gettaxcodesEndpoint
  , gettaxcodesidEndpoint
  ]

taxCodesEndpointMap :: [(Text, StripeEndpoint)]
taxCodesEndpointMap =
  [ ("GetTaxCodes", gettaxcodesEndpoint)
  , ("GetTaxCodesId", gettaxcodesidEndpoint)
  ]
