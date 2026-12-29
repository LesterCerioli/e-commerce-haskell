{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.EphemeralKeys
  ( postephemeralkeys
  , deleteephemeralkeyskey
  , ephemeralKeysEndpoints
  , ephemeralKeysEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

postephemeralkeysEndpoint :: StripeEndpoint
postephemeralkeysEndpoint = StripeEndpoint
  { endpointResource = "ephemeral_keys"
  , endpointName = "PostEphemeralKeys"
  , endpointMethod = "POST"
  , endpointPath = "/v1/ephemeral_keys"
  , endpointTable = "stripe_post_ephemeral_keys"
  }

-- | Create an ephemeral key
postephemeralkeys :: AppEnv -> StripeCall -> IO (Either Text Value)
postephemeralkeys env call = runStripeRequest env postephemeralkeysEndpoint call

deleteephemeralkeyskeyEndpoint :: StripeEndpoint
deleteephemeralkeyskeyEndpoint = StripeEndpoint
  { endpointResource = "ephemeral_keys"
  , endpointName = "DeleteEphemeralKeysKey"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/ephemeral_keys/{key}"
  , endpointTable = "stripe_delete_ephemeral_keys_key"
  }

-- | Immediately invalidate an ephemeral key
deleteephemeralkeyskey :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteephemeralkeyskey env call = runStripeRequest env deleteephemeralkeyskeyEndpoint call

ephemeralKeysEndpoints :: [StripeEndpoint]
ephemeralKeysEndpoints =
  [ postephemeralkeysEndpoint
  , deleteephemeralkeyskeyEndpoint
  ]

ephemeralKeysEndpointMap :: [(Text, StripeEndpoint)]
ephemeralKeysEndpointMap =
  [ ("PostEphemeralKeys", postephemeralkeysEndpoint)
  , ("DeleteEphemeralKeysKey", deleteephemeralkeyskeyEndpoint)
  ]
