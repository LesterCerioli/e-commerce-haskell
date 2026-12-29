{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Forwarding
  ( getforwardingrequests
  , postforwardingrequests
  , getforwardingrequestsid
  , forwardingEndpoints
  , forwardingEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getforwardingrequestsEndpoint :: StripeEndpoint
getforwardingrequestsEndpoint = StripeEndpoint
  { endpointResource = "forwarding"
  , endpointName = "GetForwardingRequests"
  , endpointMethod = "GET"
  , endpointPath = "/v1/forwarding/requests"
  , endpointTable = "stripe_get_forwarding_requests"
  }

-- | List all ForwardingRequests
getforwardingrequests :: AppEnv -> StripeCall -> IO (Either Text Value)
getforwardingrequests env call = runStripeRequest env getforwardingrequestsEndpoint call

postforwardingrequestsEndpoint :: StripeEndpoint
postforwardingrequestsEndpoint = StripeEndpoint
  { endpointResource = "forwarding"
  , endpointName = "PostForwardingRequests"
  , endpointMethod = "POST"
  , endpointPath = "/v1/forwarding/requests"
  , endpointTable = "stripe_post_forwarding_requests"
  }

-- | Create a ForwardingRequest
postforwardingrequests :: AppEnv -> StripeCall -> IO (Either Text Value)
postforwardingrequests env call = runStripeRequest env postforwardingrequestsEndpoint call

getforwardingrequestsidEndpoint :: StripeEndpoint
getforwardingrequestsidEndpoint = StripeEndpoint
  { endpointResource = "forwarding"
  , endpointName = "GetForwardingRequestsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/forwarding/requests/{id}"
  , endpointTable = "stripe_get_forwarding_requests_id"
  }

-- | Retrieve a ForwardingRequest
getforwardingrequestsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getforwardingrequestsid env call = runStripeRequest env getforwardingrequestsidEndpoint call

forwardingEndpoints :: [StripeEndpoint]
forwardingEndpoints =
  [ getforwardingrequestsEndpoint
  , postforwardingrequestsEndpoint
  , getforwardingrequestsidEndpoint
  ]

forwardingEndpointMap :: [(Text, StripeEndpoint)]
forwardingEndpointMap =
  [ ("GetForwardingRequests", getforwardingrequestsEndpoint)
  , ("PostForwardingRequests", postforwardingrequestsEndpoint)
  , ("GetForwardingRequestsId", getforwardingrequestsidEndpoint)
  ]
