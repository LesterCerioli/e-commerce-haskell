{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.AccountSessions
  ( postaccountsessions
  , accountSessionsEndpoints
  , accountSessionsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

postaccountsessionsEndpoint :: StripeEndpoint
postaccountsessionsEndpoint = StripeEndpoint
  { endpointResource = "account_sessions"
  , endpointName = "PostAccountSessions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/account_sessions"
  , endpointTable = "stripe_post_account_sessions"
  }

-- | Create an Account Session
postaccountsessions :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountsessions env call = runStripeRequest env postaccountsessionsEndpoint call

accountSessionsEndpoints :: [StripeEndpoint]
accountSessionsEndpoints =
  [ postaccountsessionsEndpoint
  ]

accountSessionsEndpointMap :: [(Text, StripeEndpoint)]
accountSessionsEndpointMap =
  [ ("PostAccountSessions", postaccountsessionsEndpoint)
  ]
