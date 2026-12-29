{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.CustomerSessions
  ( postcustomersessions
  , customerSessionsEndpoints
  , customerSessionsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

postcustomersessionsEndpoint :: StripeEndpoint
postcustomersessionsEndpoint = StripeEndpoint
  { endpointResource = "customer_sessions"
  , endpointName = "PostCustomerSessions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/customer_sessions"
  , endpointTable = "stripe_post_customer_sessions"
  }

-- | Create a Customer Session
postcustomersessions :: AppEnv -> StripeCall -> IO (Either Text Value)
postcustomersessions env call = runStripeRequest env postcustomersessionsEndpoint call

customerSessionsEndpoints :: [StripeEndpoint]
customerSessionsEndpoints =
  [ postcustomersessionsEndpoint
  ]

customerSessionsEndpointMap :: [(Text, StripeEndpoint)]
customerSessionsEndpointMap =
  [ ("PostCustomerSessions", postcustomersessionsEndpoint)
  ]
