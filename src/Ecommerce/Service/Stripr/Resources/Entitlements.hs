{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Entitlements
  ( getentitlementsactiveentitlements
  , getentitlementsactiveentitlementsid
  , getentitlementsfeatures
  , postentitlementsfeatures
  , getentitlementsfeaturesid
  , postentitlementsfeaturesid
  , entitlementsEndpoints
  , entitlementsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getentitlementsactiveentitlementsEndpoint :: StripeEndpoint
getentitlementsactiveentitlementsEndpoint = StripeEndpoint
  { endpointResource = "entitlements"
  , endpointName = "GetEntitlementsActiveEntitlements"
  , endpointMethod = "GET"
  , endpointPath = "/v1/entitlements/active_entitlements"
  , endpointTable = "stripe_get_entitlements_active_entitlements"
  }

-- | List all active entitlements
getentitlementsactiveentitlements :: AppEnv -> StripeCall -> IO (Either Text Value)
getentitlementsactiveentitlements env call = runStripeRequest env getentitlementsactiveentitlementsEndpoint call

getentitlementsactiveentitlementsidEndpoint :: StripeEndpoint
getentitlementsactiveentitlementsidEndpoint = StripeEndpoint
  { endpointResource = "entitlements"
  , endpointName = "GetEntitlementsActiveEntitlementsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/entitlements/active_entitlements/{id}"
  , endpointTable = "stripe_get_entitlements_active_entitlements_id"
  }

-- | Retrieve an active entitlement
getentitlementsactiveentitlementsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getentitlementsactiveentitlementsid env call = runStripeRequest env getentitlementsactiveentitlementsidEndpoint call

getentitlementsfeaturesEndpoint :: StripeEndpoint
getentitlementsfeaturesEndpoint = StripeEndpoint
  { endpointResource = "entitlements"
  , endpointName = "GetEntitlementsFeatures"
  , endpointMethod = "GET"
  , endpointPath = "/v1/entitlements/features"
  , endpointTable = "stripe_get_entitlements_features"
  }

-- | List all features
getentitlementsfeatures :: AppEnv -> StripeCall -> IO (Either Text Value)
getentitlementsfeatures env call = runStripeRequest env getentitlementsfeaturesEndpoint call

postentitlementsfeaturesEndpoint :: StripeEndpoint
postentitlementsfeaturesEndpoint = StripeEndpoint
  { endpointResource = "entitlements"
  , endpointName = "PostEntitlementsFeatures"
  , endpointMethod = "POST"
  , endpointPath = "/v1/entitlements/features"
  , endpointTable = "stripe_post_entitlements_features"
  }

-- | Create a feature
postentitlementsfeatures :: AppEnv -> StripeCall -> IO (Either Text Value)
postentitlementsfeatures env call = runStripeRequest env postentitlementsfeaturesEndpoint call

getentitlementsfeaturesidEndpoint :: StripeEndpoint
getentitlementsfeaturesidEndpoint = StripeEndpoint
  { endpointResource = "entitlements"
  , endpointName = "GetEntitlementsFeaturesId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/entitlements/features/{id}"
  , endpointTable = "stripe_get_entitlements_features_id"
  }

-- | Retrieve a feature
getentitlementsfeaturesid :: AppEnv -> StripeCall -> IO (Either Text Value)
getentitlementsfeaturesid env call = runStripeRequest env getentitlementsfeaturesidEndpoint call

postentitlementsfeaturesidEndpoint :: StripeEndpoint
postentitlementsfeaturesidEndpoint = StripeEndpoint
  { endpointResource = "entitlements"
  , endpointName = "PostEntitlementsFeaturesId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/entitlements/features/{id}"
  , endpointTable = "stripe_post_entitlements_features_id"
  }

-- | Updates a feature
postentitlementsfeaturesid :: AppEnv -> StripeCall -> IO (Either Text Value)
postentitlementsfeaturesid env call = runStripeRequest env postentitlementsfeaturesidEndpoint call

entitlementsEndpoints :: [StripeEndpoint]
entitlementsEndpoints =
  [ getentitlementsactiveentitlementsEndpoint
  , getentitlementsactiveentitlementsidEndpoint
  , getentitlementsfeaturesEndpoint
  , postentitlementsfeaturesEndpoint
  , getentitlementsfeaturesidEndpoint
  , postentitlementsfeaturesidEndpoint
  ]

entitlementsEndpointMap :: [(Text, StripeEndpoint)]
entitlementsEndpointMap =
  [ ("GetEntitlementsActiveEntitlements", getentitlementsactiveentitlementsEndpoint)
  , ("GetEntitlementsActiveEntitlementsId", getentitlementsactiveentitlementsidEndpoint)
  , ("GetEntitlementsFeatures", getentitlementsfeaturesEndpoint)
  , ("PostEntitlementsFeatures", postentitlementsfeaturesEndpoint)
  , ("GetEntitlementsFeaturesId", getentitlementsfeaturesidEndpoint)
  , ("PostEntitlementsFeaturesId", postentitlementsfeaturesidEndpoint)
  ]
