{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.WebhookEndpoints
  ( getwebhookendpoints
  , postwebhookendpoints
  , deletewebhookendpointswebhookendpoint
  , getwebhookendpointswebhookendpoint
  , postwebhookendpointswebhookendpoint
  , webhookEndpointsEndpoints
  , webhookEndpointsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getwebhookendpointsEndpoint :: StripeEndpoint
getwebhookendpointsEndpoint = StripeEndpoint
  { endpointResource = "webhook_endpoints"
  , endpointName = "GetWebhookEndpoints"
  , endpointMethod = "GET"
  , endpointPath = "/v1/webhook_endpoints"
  , endpointTable = "stripe_get_webhook_endpoints"
  }

-- | List all webhook endpoints
getwebhookendpoints :: AppEnv -> StripeCall -> IO (Either Text Value)
getwebhookendpoints env call = runStripeRequest env getwebhookendpointsEndpoint call

postwebhookendpointsEndpoint :: StripeEndpoint
postwebhookendpointsEndpoint = StripeEndpoint
  { endpointResource = "webhook_endpoints"
  , endpointName = "PostWebhookEndpoints"
  , endpointMethod = "POST"
  , endpointPath = "/v1/webhook_endpoints"
  , endpointTable = "stripe_post_webhook_endpoints"
  }

-- | Create a webhook endpoint
postwebhookendpoints :: AppEnv -> StripeCall -> IO (Either Text Value)
postwebhookendpoints env call = runStripeRequest env postwebhookendpointsEndpoint call

deletewebhookendpointswebhookendpointEndpoint :: StripeEndpoint
deletewebhookendpointswebhookendpointEndpoint = StripeEndpoint
  { endpointResource = "webhook_endpoints"
  , endpointName = "DeleteWebhookEndpointsWebhookEndpoint"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/webhook_endpoints/{webhook_endpoint}"
  , endpointTable = "stripe_delete_webhook_endpoints_webhook_endpoint"
  }

-- | Delete a webhook endpoint
deletewebhookendpointswebhookendpoint :: AppEnv -> StripeCall -> IO (Either Text Value)
deletewebhookendpointswebhookendpoint env call = runStripeRequest env deletewebhookendpointswebhookendpointEndpoint call

getwebhookendpointswebhookendpointEndpoint :: StripeEndpoint
getwebhookendpointswebhookendpointEndpoint = StripeEndpoint
  { endpointResource = "webhook_endpoints"
  , endpointName = "GetWebhookEndpointsWebhookEndpoint"
  , endpointMethod = "GET"
  , endpointPath = "/v1/webhook_endpoints/{webhook_endpoint}"
  , endpointTable = "stripe_get_webhook_endpoints_webhook_endpoint"
  }

-- | Retrieve a webhook endpoint
getwebhookendpointswebhookendpoint :: AppEnv -> StripeCall -> IO (Either Text Value)
getwebhookendpointswebhookendpoint env call = runStripeRequest env getwebhookendpointswebhookendpointEndpoint call

postwebhookendpointswebhookendpointEndpoint :: StripeEndpoint
postwebhookendpointswebhookendpointEndpoint = StripeEndpoint
  { endpointResource = "webhook_endpoints"
  , endpointName = "PostWebhookEndpointsWebhookEndpoint"
  , endpointMethod = "POST"
  , endpointPath = "/v1/webhook_endpoints/{webhook_endpoint}"
  , endpointTable = "stripe_post_webhook_endpoints_webhook_endpoint"
  }

-- | Update a webhook endpoint
postwebhookendpointswebhookendpoint :: AppEnv -> StripeCall -> IO (Either Text Value)
postwebhookendpointswebhookendpoint env call = runStripeRequest env postwebhookendpointswebhookendpointEndpoint call

webhookEndpointsEndpoints :: [StripeEndpoint]
webhookEndpointsEndpoints =
  [ getwebhookendpointsEndpoint
  , postwebhookendpointsEndpoint
  , deletewebhookendpointswebhookendpointEndpoint
  , getwebhookendpointswebhookendpointEndpoint
  , postwebhookendpointswebhookendpointEndpoint
  ]

webhookEndpointsEndpointMap :: [(Text, StripeEndpoint)]
webhookEndpointsEndpointMap =
  [ ("GetWebhookEndpoints", getwebhookendpointsEndpoint)
  , ("PostWebhookEndpoints", postwebhookendpointsEndpoint)
  , ("DeleteWebhookEndpointsWebhookEndpoint", deletewebhookendpointswebhookendpointEndpoint)
  , ("GetWebhookEndpointsWebhookEndpoint", getwebhookendpointswebhookendpointEndpoint)
  , ("PostWebhookEndpointsWebhookEndpoint", postwebhookendpointswebhookendpointEndpoint)
  ]
