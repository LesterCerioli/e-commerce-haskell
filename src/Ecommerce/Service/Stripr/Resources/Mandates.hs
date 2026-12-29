{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Mandates
  ( getmandatesmandate
  , mandatesEndpoints
  , mandatesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getmandatesmandateEndpoint :: StripeEndpoint
getmandatesmandateEndpoint = StripeEndpoint
  { endpointResource = "mandates"
  , endpointName = "GetMandatesMandate"
  , endpointMethod = "GET"
  , endpointPath = "/v1/mandates/{mandate}"
  , endpointTable = "stripe_get_mandates_mandate"
  }

-- | Retrieve a Mandate
getmandatesmandate :: AppEnv -> StripeCall -> IO (Either Text Value)
getmandatesmandate env call = runStripeRequest env getmandatesmandateEndpoint call

mandatesEndpoints :: [StripeEndpoint]
mandatesEndpoints =
  [ getmandatesmandateEndpoint
  ]

mandatesEndpointMap :: [(Text, StripeEndpoint)]
mandatesEndpointMap =
  [ ("GetMandatesMandate", getmandatesmandateEndpoint)
  ]
