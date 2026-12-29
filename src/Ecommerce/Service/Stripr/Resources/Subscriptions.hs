{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Subscriptions
  ( getsubscriptions
  , postsubscriptions
  , getsubscriptionssearch
  , deletesubscriptionssubscriptionexposedid
  , getsubscriptionssubscriptionexposedid
  , postsubscriptionssubscriptionexposedid
  , deletesubscriptionssubscriptionexposediddiscount
  , postsubscriptionssubscriptionmigrate
  , postsubscriptionssubscriptionpause
  , postsubscriptionssubscriptionresume
  , subscriptionsEndpoints
  , subscriptionsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getsubscriptionsEndpoint :: StripeEndpoint
getsubscriptionsEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "GetSubscriptions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/subscriptions"
  , endpointTable = "stripe_get_subscriptions"
  }

-- | List subscriptions
getsubscriptions :: AppEnv -> StripeCall -> IO (Either Text Value)
getsubscriptions env call = runStripeRequest env getsubscriptionsEndpoint call

postsubscriptionsEndpoint :: StripeEndpoint
postsubscriptionsEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "PostSubscriptions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscriptions"
  , endpointTable = "stripe_post_subscriptions"
  }

-- | Create a subscription
postsubscriptions :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptions env call = runStripeRequest env postsubscriptionsEndpoint call

getsubscriptionssearchEndpoint :: StripeEndpoint
getsubscriptionssearchEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "GetSubscriptionsSearch"
  , endpointMethod = "GET"
  , endpointPath = "/v1/subscriptions/search"
  , endpointTable = "stripe_get_subscriptions_search"
  }

-- | Search subscriptions
getsubscriptionssearch :: AppEnv -> StripeCall -> IO (Either Text Value)
getsubscriptionssearch env call = runStripeRequest env getsubscriptionssearchEndpoint call

deletesubscriptionssubscriptionexposedidEndpoint :: StripeEndpoint
deletesubscriptionssubscriptionexposedidEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "DeleteSubscriptionsSubscriptionExposedId"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/subscriptions/{subscription_exposed_id}"
  , endpointTable = "stripe_delete_subscriptions_subscription_exposed_id"
  }

-- | Cancel a subscription
deletesubscriptionssubscriptionexposedid :: AppEnv -> StripeCall -> IO (Either Text Value)
deletesubscriptionssubscriptionexposedid env call = runStripeRequest env deletesubscriptionssubscriptionexposedidEndpoint call

getsubscriptionssubscriptionexposedidEndpoint :: StripeEndpoint
getsubscriptionssubscriptionexposedidEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "GetSubscriptionsSubscriptionExposedId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/subscriptions/{subscription_exposed_id}"
  , endpointTable = "stripe_get_subscriptions_subscription_exposed_id"
  }

-- | Retrieve a subscription
getsubscriptionssubscriptionexposedid :: AppEnv -> StripeCall -> IO (Either Text Value)
getsubscriptionssubscriptionexposedid env call = runStripeRequest env getsubscriptionssubscriptionexposedidEndpoint call

postsubscriptionssubscriptionexposedidEndpoint :: StripeEndpoint
postsubscriptionssubscriptionexposedidEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "PostSubscriptionsSubscriptionExposedId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscriptions/{subscription_exposed_id}"
  , endpointTable = "stripe_post_subscriptions_subscription_exposed_id"
  }

-- | Update a subscription
postsubscriptionssubscriptionexposedid :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionssubscriptionexposedid env call = runStripeRequest env postsubscriptionssubscriptionexposedidEndpoint call

deletesubscriptionssubscriptionexposediddiscountEndpoint :: StripeEndpoint
deletesubscriptionssubscriptionexposediddiscountEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "DeleteSubscriptionsSubscriptionExposedIdDiscount"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/subscriptions/{subscription_exposed_id}/discount"
  , endpointTable = "stripe_delete_subscriptions_subscription_exposed_id_discount"
  }

-- | Delete a subscription discount
deletesubscriptionssubscriptionexposediddiscount :: AppEnv -> StripeCall -> IO (Either Text Value)
deletesubscriptionssubscriptionexposediddiscount env call = runStripeRequest env deletesubscriptionssubscriptionexposediddiscountEndpoint call

postsubscriptionssubscriptionmigrateEndpoint :: StripeEndpoint
postsubscriptionssubscriptionmigrateEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "PostSubscriptionsSubscriptionMigrate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscriptions/{subscription}/migrate"
  , endpointTable = "stripe_post_subscriptions_subscription_migrate"
  }

-- | Migrate a subscription
postsubscriptionssubscriptionmigrate :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionssubscriptionmigrate env call = runStripeRequest env postsubscriptionssubscriptionmigrateEndpoint call

postsubscriptionssubscriptionpauseEndpoint :: StripeEndpoint
postsubscriptionssubscriptionpauseEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "PostSubscriptionsSubscriptionPause"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscriptions/{subscription}/pause"
  , endpointTable = "stripe_post_subscriptions_subscription_pause"
  }

-- | Pause a subscription
postsubscriptionssubscriptionpause :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionssubscriptionpause env call = runStripeRequest env postsubscriptionssubscriptionpauseEndpoint call

postsubscriptionssubscriptionresumeEndpoint :: StripeEndpoint
postsubscriptionssubscriptionresumeEndpoint = StripeEndpoint
  { endpointResource = "subscriptions"
  , endpointName = "PostSubscriptionsSubscriptionResume"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscriptions/{subscription}/resume"
  , endpointTable = "stripe_post_subscriptions_subscription_resume"
  }

-- | Resume a subscription
postsubscriptionssubscriptionresume :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionssubscriptionresume env call = runStripeRequest env postsubscriptionssubscriptionresumeEndpoint call

subscriptionsEndpoints :: [StripeEndpoint]
subscriptionsEndpoints =
  [ getsubscriptionsEndpoint
  , postsubscriptionsEndpoint
  , getsubscriptionssearchEndpoint
  , deletesubscriptionssubscriptionexposedidEndpoint
  , getsubscriptionssubscriptionexposedidEndpoint
  , postsubscriptionssubscriptionexposedidEndpoint
  , deletesubscriptionssubscriptionexposediddiscountEndpoint
  , postsubscriptionssubscriptionmigrateEndpoint
  , postsubscriptionssubscriptionpauseEndpoint
  , postsubscriptionssubscriptionresumeEndpoint
  ]

subscriptionsEndpointMap :: [(Text, StripeEndpoint)]
subscriptionsEndpointMap =
  [ ("GetSubscriptions", getsubscriptionsEndpoint)
  , ("PostSubscriptions", postsubscriptionsEndpoint)
  , ("GetSubscriptionsSearch", getsubscriptionssearchEndpoint)
  , ("DeleteSubscriptionsSubscriptionExposedId", deletesubscriptionssubscriptionexposedidEndpoint)
  , ("GetSubscriptionsSubscriptionExposedId", getsubscriptionssubscriptionexposedidEndpoint)
  , ("PostSubscriptionsSubscriptionExposedId", postsubscriptionssubscriptionexposedidEndpoint)
  , ("DeleteSubscriptionsSubscriptionExposedIdDiscount", deletesubscriptionssubscriptionexposediddiscountEndpoint)
  , ("PostSubscriptionsSubscriptionMigrate", postsubscriptionssubscriptionmigrateEndpoint)
  , ("PostSubscriptionsSubscriptionPause", postsubscriptionssubscriptionpauseEndpoint)
  , ("PostSubscriptionsSubscriptionResume", postsubscriptionssubscriptionresumeEndpoint)
  ]
