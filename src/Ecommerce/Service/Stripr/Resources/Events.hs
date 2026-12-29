{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Events
  ( getevents
  , geteventsid
  , eventsEndpoints
  , eventsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

geteventsEndpoint :: StripeEndpoint
geteventsEndpoint = StripeEndpoint
  { endpointResource = "events"
  , endpointName = "GetEvents"
  , endpointMethod = "GET"
  , endpointPath = "/v1/events"
  , endpointTable = "stripe_get_events"
  }

-- | List all events
getevents :: AppEnv -> StripeCall -> IO (Either Text Value)
getevents env call = runStripeRequest env geteventsEndpoint call

geteventsidEndpoint :: StripeEndpoint
geteventsidEndpoint = StripeEndpoint
  { endpointResource = "events"
  , endpointName = "GetEventsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/events/{id}"
  , endpointTable = "stripe_get_events_id"
  }

-- | Retrieve an event
geteventsid :: AppEnv -> StripeCall -> IO (Either Text Value)
geteventsid env call = runStripeRequest env geteventsidEndpoint call

eventsEndpoints :: [StripeEndpoint]
eventsEndpoints =
  [ geteventsEndpoint
  , geteventsidEndpoint
  ]

eventsEndpointMap :: [(Text, StripeEndpoint)]
eventsEndpointMap =
  [ ("GetEvents", geteventsEndpoint)
  , ("GetEventsId", geteventsidEndpoint)
  ]
