{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.LinkAccountSessions
  ( postlinkaccountsessions
  , getlinkaccountsessionssession
  , linkAccountSessionsEndpoints
  , linkAccountSessionsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

postlinkaccountsessionsEndpoint :: StripeEndpoint
postlinkaccountsessionsEndpoint = StripeEndpoint
  { endpointResource = "link_account_sessions"
  , endpointName = "PostLinkAccountSessions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/link_account_sessions"
  , endpointTable = "stripe_post_link_account_sessions"
  }

-- | Create a Session
postlinkaccountsessions :: AppEnv -> StripeCall -> IO (Either Text Value)
postlinkaccountsessions env call = runStripeRequest env postlinkaccountsessionsEndpoint call

getlinkaccountsessionssessionEndpoint :: StripeEndpoint
getlinkaccountsessionssessionEndpoint = StripeEndpoint
  { endpointResource = "link_account_sessions"
  , endpointName = "GetLinkAccountSessionsSession"
  , endpointMethod = "GET"
  , endpointPath = "/v1/link_account_sessions/{session}"
  , endpointTable = "stripe_get_link_account_sessions_session"
  }

-- | Retrieve a Session
getlinkaccountsessionssession :: AppEnv -> StripeCall -> IO (Either Text Value)
getlinkaccountsessionssession env call = runStripeRequest env getlinkaccountsessionssessionEndpoint call

linkAccountSessionsEndpoints :: [StripeEndpoint]
linkAccountSessionsEndpoints =
  [ postlinkaccountsessionsEndpoint
  , getlinkaccountsessionssessionEndpoint
  ]

linkAccountSessionsEndpointMap :: [(Text, StripeEndpoint)]
linkAccountSessionsEndpointMap =
  [ ("PostLinkAccountSessions", postlinkaccountsessionsEndpoint)
  , ("GetLinkAccountSessionsSession", getlinkaccountsessionssessionEndpoint)
  ]
