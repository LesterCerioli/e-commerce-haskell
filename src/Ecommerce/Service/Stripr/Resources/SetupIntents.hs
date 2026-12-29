{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.SetupIntents
  ( getsetupintents
  , postsetupintents
  , getsetupintentsintent
  , postsetupintentsintent
  , postsetupintentsintentcancel
  , postsetupintentsintentconfirm
  , postsetupintentsintentverifymicrodeposits
  , setupIntentsEndpoints
  , setupIntentsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getsetupintentsEndpoint :: StripeEndpoint
getsetupintentsEndpoint = StripeEndpoint
  { endpointResource = "setup_intents"
  , endpointName = "GetSetupIntents"
  , endpointMethod = "GET"
  , endpointPath = "/v1/setup_intents"
  , endpointTable = "stripe_get_setup_intents"
  }

-- | List all SetupIntents
getsetupintents :: AppEnv -> StripeCall -> IO (Either Text Value)
getsetupintents env call = runStripeRequest env getsetupintentsEndpoint call

postsetupintentsEndpoint :: StripeEndpoint
postsetupintentsEndpoint = StripeEndpoint
  { endpointResource = "setup_intents"
  , endpointName = "PostSetupIntents"
  , endpointMethod = "POST"
  , endpointPath = "/v1/setup_intents"
  , endpointTable = "stripe_post_setup_intents"
  }

-- | Create a SetupIntent
postsetupintents :: AppEnv -> StripeCall -> IO (Either Text Value)
postsetupintents env call = runStripeRequest env postsetupintentsEndpoint call

getsetupintentsintentEndpoint :: StripeEndpoint
getsetupintentsintentEndpoint = StripeEndpoint
  { endpointResource = "setup_intents"
  , endpointName = "GetSetupIntentsIntent"
  , endpointMethod = "GET"
  , endpointPath = "/v1/setup_intents/{intent}"
  , endpointTable = "stripe_get_setup_intents_intent"
  }

-- | Retrieve a SetupIntent
getsetupintentsintent :: AppEnv -> StripeCall -> IO (Either Text Value)
getsetupintentsintent env call = runStripeRequest env getsetupintentsintentEndpoint call

postsetupintentsintentEndpoint :: StripeEndpoint
postsetupintentsintentEndpoint = StripeEndpoint
  { endpointResource = "setup_intents"
  , endpointName = "PostSetupIntentsIntent"
  , endpointMethod = "POST"
  , endpointPath = "/v1/setup_intents/{intent}"
  , endpointTable = "stripe_post_setup_intents_intent"
  }

-- | Update a SetupIntent
postsetupintentsintent :: AppEnv -> StripeCall -> IO (Either Text Value)
postsetupintentsintent env call = runStripeRequest env postsetupintentsintentEndpoint call

postsetupintentsintentcancelEndpoint :: StripeEndpoint
postsetupintentsintentcancelEndpoint = StripeEndpoint
  { endpointResource = "setup_intents"
  , endpointName = "PostSetupIntentsIntentCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/setup_intents/{intent}/cancel"
  , endpointTable = "stripe_post_setup_intents_intent_cancel"
  }

-- | Cancel a SetupIntent
postsetupintentsintentcancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postsetupintentsintentcancel env call = runStripeRequest env postsetupintentsintentcancelEndpoint call

postsetupintentsintentconfirmEndpoint :: StripeEndpoint
postsetupintentsintentconfirmEndpoint = StripeEndpoint
  { endpointResource = "setup_intents"
  , endpointName = "PostSetupIntentsIntentConfirm"
  , endpointMethod = "POST"
  , endpointPath = "/v1/setup_intents/{intent}/confirm"
  , endpointTable = "stripe_post_setup_intents_intent_confirm"
  }

-- | Confirm a SetupIntent
postsetupintentsintentconfirm :: AppEnv -> StripeCall -> IO (Either Text Value)
postsetupintentsintentconfirm env call = runStripeRequest env postsetupintentsintentconfirmEndpoint call

postsetupintentsintentverifymicrodepositsEndpoint :: StripeEndpoint
postsetupintentsintentverifymicrodepositsEndpoint = StripeEndpoint
  { endpointResource = "setup_intents"
  , endpointName = "PostSetupIntentsIntentVerifyMicrodeposits"
  , endpointMethod = "POST"
  , endpointPath = "/v1/setup_intents/{intent}/verify_microdeposits"
  , endpointTable = "stripe_post_setup_intents_intent_verify_microdeposits"
  }

-- | Verify microdeposits on a SetupIntent
postsetupintentsintentverifymicrodeposits :: AppEnv -> StripeCall -> IO (Either Text Value)
postsetupintentsintentverifymicrodeposits env call = runStripeRequest env postsetupintentsintentverifymicrodepositsEndpoint call

setupIntentsEndpoints :: [StripeEndpoint]
setupIntentsEndpoints =
  [ getsetupintentsEndpoint
  , postsetupintentsEndpoint
  , getsetupintentsintentEndpoint
  , postsetupintentsintentEndpoint
  , postsetupintentsintentcancelEndpoint
  , postsetupintentsintentconfirmEndpoint
  , postsetupintentsintentverifymicrodepositsEndpoint
  ]

setupIntentsEndpointMap :: [(Text, StripeEndpoint)]
setupIntentsEndpointMap =
  [ ("GetSetupIntents", getsetupintentsEndpoint)
  , ("PostSetupIntents", postsetupintentsEndpoint)
  , ("GetSetupIntentsIntent", getsetupintentsintentEndpoint)
  , ("PostSetupIntentsIntent", postsetupintentsintentEndpoint)
  , ("PostSetupIntentsIntentCancel", postsetupintentsintentcancelEndpoint)
  , ("PostSetupIntentsIntentConfirm", postsetupintentsintentconfirmEndpoint)
  , ("PostSetupIntentsIntentVerifyMicrodeposits", postsetupintentsintentverifymicrodepositsEndpoint)
  ]
