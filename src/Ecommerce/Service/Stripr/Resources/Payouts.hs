{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Payouts
  ( getpayouts
  , postpayouts
  , getpayoutspayout
  , postpayoutspayout
  , postpayoutspayoutcancel
  , postpayoutspayoutreverse
  , payoutsEndpoints
  , payoutsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpayoutsEndpoint :: StripeEndpoint
getpayoutsEndpoint = StripeEndpoint
  { endpointResource = "payouts"
  , endpointName = "GetPayouts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payouts"
  , endpointTable = "stripe_get_payouts"
  }

-- | List all payouts
getpayouts :: AppEnv -> StripeCall -> IO (Either Text Value)
getpayouts env call = runStripeRequest env getpayoutsEndpoint call

postpayoutsEndpoint :: StripeEndpoint
postpayoutsEndpoint = StripeEndpoint
  { endpointResource = "payouts"
  , endpointName = "PostPayouts"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payouts"
  , endpointTable = "stripe_post_payouts"
  }

-- | Create a payout
postpayouts :: AppEnv -> StripeCall -> IO (Either Text Value)
postpayouts env call = runStripeRequest env postpayoutsEndpoint call

getpayoutspayoutEndpoint :: StripeEndpoint
getpayoutspayoutEndpoint = StripeEndpoint
  { endpointResource = "payouts"
  , endpointName = "GetPayoutsPayout"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payouts/{payout}"
  , endpointTable = "stripe_get_payouts_payout"
  }

-- | Retrieve a payout
getpayoutspayout :: AppEnv -> StripeCall -> IO (Either Text Value)
getpayoutspayout env call = runStripeRequest env getpayoutspayoutEndpoint call

postpayoutspayoutEndpoint :: StripeEndpoint
postpayoutspayoutEndpoint = StripeEndpoint
  { endpointResource = "payouts"
  , endpointName = "PostPayoutsPayout"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payouts/{payout}"
  , endpointTable = "stripe_post_payouts_payout"
  }

-- | Update a payout
postpayoutspayout :: AppEnv -> StripeCall -> IO (Either Text Value)
postpayoutspayout env call = runStripeRequest env postpayoutspayoutEndpoint call

postpayoutspayoutcancelEndpoint :: StripeEndpoint
postpayoutspayoutcancelEndpoint = StripeEndpoint
  { endpointResource = "payouts"
  , endpointName = "PostPayoutsPayoutCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payouts/{payout}/cancel"
  , endpointTable = "stripe_post_payouts_payout_cancel"
  }

-- | Cancel a payout
postpayoutspayoutcancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postpayoutspayoutcancel env call = runStripeRequest env postpayoutspayoutcancelEndpoint call

postpayoutspayoutreverseEndpoint :: StripeEndpoint
postpayoutspayoutreverseEndpoint = StripeEndpoint
  { endpointResource = "payouts"
  , endpointName = "PostPayoutsPayoutReverse"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payouts/{payout}/reverse"
  , endpointTable = "stripe_post_payouts_payout_reverse"
  }

-- | Reverse a payout
postpayoutspayoutreverse :: AppEnv -> StripeCall -> IO (Either Text Value)
postpayoutspayoutreverse env call = runStripeRequest env postpayoutspayoutreverseEndpoint call

payoutsEndpoints :: [StripeEndpoint]
payoutsEndpoints =
  [ getpayoutsEndpoint
  , postpayoutsEndpoint
  , getpayoutspayoutEndpoint
  , postpayoutspayoutEndpoint
  , postpayoutspayoutcancelEndpoint
  , postpayoutspayoutreverseEndpoint
  ]

payoutsEndpointMap :: [(Text, StripeEndpoint)]
payoutsEndpointMap =
  [ ("GetPayouts", getpayoutsEndpoint)
  , ("PostPayouts", postpayoutsEndpoint)
  , ("GetPayoutsPayout", getpayoutspayoutEndpoint)
  , ("PostPayoutsPayout", postpayoutspayoutEndpoint)
  , ("PostPayoutsPayoutCancel", postpayoutspayoutcancelEndpoint)
  , ("PostPayoutsPayoutReverse", postpayoutspayoutreverseEndpoint)
  ]
