{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Plans
  ( getplans
  , postplans
  , deleteplansplan
  , getplansplan
  , postplansplan
  , plansEndpoints
  , plansEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getplansEndpoint :: StripeEndpoint
getplansEndpoint = StripeEndpoint
  { endpointResource = "plans"
  , endpointName = "GetPlans"
  , endpointMethod = "GET"
  , endpointPath = "/v1/plans"
  , endpointTable = "stripe_get_plans"
  }

-- | List all plans
getplans :: AppEnv -> StripeCall -> IO (Either Text Value)
getplans env call = runStripeRequest env getplansEndpoint call

postplansEndpoint :: StripeEndpoint
postplansEndpoint = StripeEndpoint
  { endpointResource = "plans"
  , endpointName = "PostPlans"
  , endpointMethod = "POST"
  , endpointPath = "/v1/plans"
  , endpointTable = "stripe_post_plans"
  }

-- | Create a plan
postplans :: AppEnv -> StripeCall -> IO (Either Text Value)
postplans env call = runStripeRequest env postplansEndpoint call

deleteplansplanEndpoint :: StripeEndpoint
deleteplansplanEndpoint = StripeEndpoint
  { endpointResource = "plans"
  , endpointName = "DeletePlansPlan"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/plans/{plan}"
  , endpointTable = "stripe_delete_plans_plan"
  }

-- | Delete a plan
deleteplansplan :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteplansplan env call = runStripeRequest env deleteplansplanEndpoint call

getplansplanEndpoint :: StripeEndpoint
getplansplanEndpoint = StripeEndpoint
  { endpointResource = "plans"
  , endpointName = "GetPlansPlan"
  , endpointMethod = "GET"
  , endpointPath = "/v1/plans/{plan}"
  , endpointTable = "stripe_get_plans_plan"
  }

-- | Retrieve a plan
getplansplan :: AppEnv -> StripeCall -> IO (Either Text Value)
getplansplan env call = runStripeRequest env getplansplanEndpoint call

postplansplanEndpoint :: StripeEndpoint
postplansplanEndpoint = StripeEndpoint
  { endpointResource = "plans"
  , endpointName = "PostPlansPlan"
  , endpointMethod = "POST"
  , endpointPath = "/v1/plans/{plan}"
  , endpointTable = "stripe_post_plans_plan"
  }

-- | Update a plan
postplansplan :: AppEnv -> StripeCall -> IO (Either Text Value)
postplansplan env call = runStripeRequest env postplansplanEndpoint call

plansEndpoints :: [StripeEndpoint]
plansEndpoints =
  [ getplansEndpoint
  , postplansEndpoint
  , deleteplansplanEndpoint
  , getplansplanEndpoint
  , postplansplanEndpoint
  ]

plansEndpointMap :: [(Text, StripeEndpoint)]
plansEndpointMap =
  [ ("GetPlans", getplansEndpoint)
  , ("PostPlans", postplansEndpoint)
  , ("DeletePlansPlan", deleteplansplanEndpoint)
  , ("GetPlansPlan", getplansplanEndpoint)
  , ("PostPlansPlan", postplansplanEndpoint)
  ]
