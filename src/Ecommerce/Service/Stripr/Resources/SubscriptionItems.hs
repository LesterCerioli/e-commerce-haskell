{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.SubscriptionItems
  ( getsubscriptionitems
  , postsubscriptionitems
  , deletesubscriptionitemsitem
  , getsubscriptionitemsitem
  , postsubscriptionitemsitem
  , subscriptionItemsEndpoints
  , subscriptionItemsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getsubscriptionitemsEndpoint :: StripeEndpoint
getsubscriptionitemsEndpoint = StripeEndpoint
  { endpointResource = "subscription_items"
  , endpointName = "GetSubscriptionItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/subscription_items"
  , endpointTable = "stripe_get_subscription_items"
  }

-- | List all subscription items
getsubscriptionitems :: AppEnv -> StripeCall -> IO (Either Text Value)
getsubscriptionitems env call = runStripeRequest env getsubscriptionitemsEndpoint call

postsubscriptionitemsEndpoint :: StripeEndpoint
postsubscriptionitemsEndpoint = StripeEndpoint
  { endpointResource = "subscription_items"
  , endpointName = "PostSubscriptionItems"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscription_items"
  , endpointTable = "stripe_post_subscription_items"
  }

-- | Create a subscription item
postsubscriptionitems :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionitems env call = runStripeRequest env postsubscriptionitemsEndpoint call

deletesubscriptionitemsitemEndpoint :: StripeEndpoint
deletesubscriptionitemsitemEndpoint = StripeEndpoint
  { endpointResource = "subscription_items"
  , endpointName = "DeleteSubscriptionItemsItem"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/subscription_items/{item}"
  , endpointTable = "stripe_delete_subscription_items_item"
  }

-- | Delete a subscription item
deletesubscriptionitemsitem :: AppEnv -> StripeCall -> IO (Either Text Value)
deletesubscriptionitemsitem env call = runStripeRequest env deletesubscriptionitemsitemEndpoint call

getsubscriptionitemsitemEndpoint :: StripeEndpoint
getsubscriptionitemsitemEndpoint = StripeEndpoint
  { endpointResource = "subscription_items"
  , endpointName = "GetSubscriptionItemsItem"
  , endpointMethod = "GET"
  , endpointPath = "/v1/subscription_items/{item}"
  , endpointTable = "stripe_get_subscription_items_item"
  }

-- | Retrieve a subscription item
getsubscriptionitemsitem :: AppEnv -> StripeCall -> IO (Either Text Value)
getsubscriptionitemsitem env call = runStripeRequest env getsubscriptionitemsitemEndpoint call

postsubscriptionitemsitemEndpoint :: StripeEndpoint
postsubscriptionitemsitemEndpoint = StripeEndpoint
  { endpointResource = "subscription_items"
  , endpointName = "PostSubscriptionItemsItem"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscription_items/{item}"
  , endpointTable = "stripe_post_subscription_items_item"
  }

-- | Update a subscription item
postsubscriptionitemsitem :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionitemsitem env call = runStripeRequest env postsubscriptionitemsitemEndpoint call

subscriptionItemsEndpoints :: [StripeEndpoint]
subscriptionItemsEndpoints =
  [ getsubscriptionitemsEndpoint
  , postsubscriptionitemsEndpoint
  , deletesubscriptionitemsitemEndpoint
  , getsubscriptionitemsitemEndpoint
  , postsubscriptionitemsitemEndpoint
  ]

subscriptionItemsEndpointMap :: [(Text, StripeEndpoint)]
subscriptionItemsEndpointMap =
  [ ("GetSubscriptionItems", getsubscriptionitemsEndpoint)
  , ("PostSubscriptionItems", postsubscriptionitemsEndpoint)
  , ("DeleteSubscriptionItemsItem", deletesubscriptionitemsitemEndpoint)
  , ("GetSubscriptionItemsItem", getsubscriptionitemsitemEndpoint)
  , ("PostSubscriptionItemsItem", postsubscriptionitemsitemEndpoint)
  ]
