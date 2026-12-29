{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Checkout
  ( getcheckoutsessions
  , postcheckoutsessions
  , getcheckoutsessionssession
  , postcheckoutsessionssession
  , postcheckoutsessionssessionexpire
  , getcheckoutsessionssessionlineitems
  , checkoutEndpoints
  , checkoutEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getcheckoutsessionsEndpoint :: StripeEndpoint
getcheckoutsessionsEndpoint = StripeEndpoint
  { endpointResource = "checkout"
  , endpointName = "GetCheckoutSessions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/checkout/sessions"
  , endpointTable = "stripe_get_checkout_sessions"
  }

-- | List all Checkout Sessions
getcheckoutsessions :: AppEnv -> StripeCall -> IO (Either Text Value)
getcheckoutsessions env call = runStripeRequest env getcheckoutsessionsEndpoint call

postcheckoutsessionsEndpoint :: StripeEndpoint
postcheckoutsessionsEndpoint = StripeEndpoint
  { endpointResource = "checkout"
  , endpointName = "PostCheckoutSessions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/checkout/sessions"
  , endpointTable = "stripe_post_checkout_sessions"
  }

-- | Create a Checkout Session
postcheckoutsessions :: AppEnv -> StripeCall -> IO (Either Text Value)
postcheckoutsessions env call = runStripeRequest env postcheckoutsessionsEndpoint call

getcheckoutsessionssessionEndpoint :: StripeEndpoint
getcheckoutsessionssessionEndpoint = StripeEndpoint
  { endpointResource = "checkout"
  , endpointName = "GetCheckoutSessionsSession"
  , endpointMethod = "GET"
  , endpointPath = "/v1/checkout/sessions/{session}"
  , endpointTable = "stripe_get_checkout_sessions_session"
  }

-- | Retrieve a Checkout Session
getcheckoutsessionssession :: AppEnv -> StripeCall -> IO (Either Text Value)
getcheckoutsessionssession env call = runStripeRequest env getcheckoutsessionssessionEndpoint call

postcheckoutsessionssessionEndpoint :: StripeEndpoint
postcheckoutsessionssessionEndpoint = StripeEndpoint
  { endpointResource = "checkout"
  , endpointName = "PostCheckoutSessionsSession"
  , endpointMethod = "POST"
  , endpointPath = "/v1/checkout/sessions/{session}"
  , endpointTable = "stripe_post_checkout_sessions_session"
  }

-- | Update a Checkout Session
postcheckoutsessionssession :: AppEnv -> StripeCall -> IO (Either Text Value)
postcheckoutsessionssession env call = runStripeRequest env postcheckoutsessionssessionEndpoint call

postcheckoutsessionssessionexpireEndpoint :: StripeEndpoint
postcheckoutsessionssessionexpireEndpoint = StripeEndpoint
  { endpointResource = "checkout"
  , endpointName = "PostCheckoutSessionsSessionExpire"
  , endpointMethod = "POST"
  , endpointPath = "/v1/checkout/sessions/{session}/expire"
  , endpointTable = "stripe_post_checkout_sessions_session_expire"
  }

-- | Expire a Checkout Session
postcheckoutsessionssessionexpire :: AppEnv -> StripeCall -> IO (Either Text Value)
postcheckoutsessionssessionexpire env call = runStripeRequest env postcheckoutsessionssessionexpireEndpoint call

getcheckoutsessionssessionlineitemsEndpoint :: StripeEndpoint
getcheckoutsessionssessionlineitemsEndpoint = StripeEndpoint
  { endpointResource = "checkout"
  , endpointName = "GetCheckoutSessionsSessionLineItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/checkout/sessions/{session}/line_items"
  , endpointTable = "stripe_get_checkout_sessions_session_line_items"
  }

-- | Retrieve a Checkout Session's line items
getcheckoutsessionssessionlineitems :: AppEnv -> StripeCall -> IO (Either Text Value)
getcheckoutsessionssessionlineitems env call = runStripeRequest env getcheckoutsessionssessionlineitemsEndpoint call

checkoutEndpoints :: [StripeEndpoint]
checkoutEndpoints =
  [ getcheckoutsessionsEndpoint
  , postcheckoutsessionsEndpoint
  , getcheckoutsessionssessionEndpoint
  , postcheckoutsessionssessionEndpoint
  , postcheckoutsessionssessionexpireEndpoint
  , getcheckoutsessionssessionlineitemsEndpoint
  ]

checkoutEndpointMap :: [(Text, StripeEndpoint)]
checkoutEndpointMap =
  [ ("GetCheckoutSessions", getcheckoutsessionsEndpoint)
  , ("PostCheckoutSessions", postcheckoutsessionsEndpoint)
  , ("GetCheckoutSessionsSession", getcheckoutsessionssessionEndpoint)
  , ("PostCheckoutSessionsSession", postcheckoutsessionssessionEndpoint)
  , ("PostCheckoutSessionsSessionExpire", postcheckoutsessionssessionexpireEndpoint)
  , ("GetCheckoutSessionsSessionLineItems", getcheckoutsessionssessionlineitemsEndpoint)
  ]
