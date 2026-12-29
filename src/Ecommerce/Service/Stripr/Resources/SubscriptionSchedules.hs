{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.SubscriptionSchedules
  ( getsubscriptionschedules
  , postsubscriptionschedules
  , getsubscriptionschedulesschedule
  , postsubscriptionschedulesschedule
  , postsubscriptionschedulesschedulecancel
  , postsubscriptionschedulesschedulerelease
  , subscriptionSchedulesEndpoints
  , subscriptionSchedulesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getsubscriptionschedulesEndpoint :: StripeEndpoint
getsubscriptionschedulesEndpoint = StripeEndpoint
  { endpointResource = "subscription_schedules"
  , endpointName = "GetSubscriptionSchedules"
  , endpointMethod = "GET"
  , endpointPath = "/v1/subscription_schedules"
  , endpointTable = "stripe_get_subscription_schedules"
  }

-- | List all schedules
getsubscriptionschedules :: AppEnv -> StripeCall -> IO (Either Text Value)
getsubscriptionschedules env call = runStripeRequest env getsubscriptionschedulesEndpoint call

postsubscriptionschedulesEndpoint :: StripeEndpoint
postsubscriptionschedulesEndpoint = StripeEndpoint
  { endpointResource = "subscription_schedules"
  , endpointName = "PostSubscriptionSchedules"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscription_schedules"
  , endpointTable = "stripe_post_subscription_schedules"
  }

-- | Create a schedule
postsubscriptionschedules :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionschedules env call = runStripeRequest env postsubscriptionschedulesEndpoint call

getsubscriptionschedulesscheduleEndpoint :: StripeEndpoint
getsubscriptionschedulesscheduleEndpoint = StripeEndpoint
  { endpointResource = "subscription_schedules"
  , endpointName = "GetSubscriptionSchedulesSchedule"
  , endpointMethod = "GET"
  , endpointPath = "/v1/subscription_schedules/{schedule}"
  , endpointTable = "stripe_get_subscription_schedules_schedule"
  }

-- | Retrieve a schedule
getsubscriptionschedulesschedule :: AppEnv -> StripeCall -> IO (Either Text Value)
getsubscriptionschedulesschedule env call = runStripeRequest env getsubscriptionschedulesscheduleEndpoint call

postsubscriptionschedulesscheduleEndpoint :: StripeEndpoint
postsubscriptionschedulesscheduleEndpoint = StripeEndpoint
  { endpointResource = "subscription_schedules"
  , endpointName = "PostSubscriptionSchedulesSchedule"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscription_schedules/{schedule}"
  , endpointTable = "stripe_post_subscription_schedules_schedule"
  }

-- | Update a schedule
postsubscriptionschedulesschedule :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionschedulesschedule env call = runStripeRequest env postsubscriptionschedulesscheduleEndpoint call

postsubscriptionschedulesschedulecancelEndpoint :: StripeEndpoint
postsubscriptionschedulesschedulecancelEndpoint = StripeEndpoint
  { endpointResource = "subscription_schedules"
  , endpointName = "PostSubscriptionSchedulesScheduleCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscription_schedules/{schedule}/cancel"
  , endpointTable = "stripe_post_subscription_schedules_schedule_cancel"
  }

-- | Cancel a schedule
postsubscriptionschedulesschedulecancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionschedulesschedulecancel env call = runStripeRequest env postsubscriptionschedulesschedulecancelEndpoint call

postsubscriptionschedulesschedulereleaseEndpoint :: StripeEndpoint
postsubscriptionschedulesschedulereleaseEndpoint = StripeEndpoint
  { endpointResource = "subscription_schedules"
  , endpointName = "PostSubscriptionSchedulesScheduleRelease"
  , endpointMethod = "POST"
  , endpointPath = "/v1/subscription_schedules/{schedule}/release"
  , endpointTable = "stripe_post_subscription_schedules_schedule_release"
  }

-- | Release a schedule
postsubscriptionschedulesschedulerelease :: AppEnv -> StripeCall -> IO (Either Text Value)
postsubscriptionschedulesschedulerelease env call = runStripeRequest env postsubscriptionschedulesschedulereleaseEndpoint call

subscriptionSchedulesEndpoints :: [StripeEndpoint]
subscriptionSchedulesEndpoints =
  [ getsubscriptionschedulesEndpoint
  , postsubscriptionschedulesEndpoint
  , getsubscriptionschedulesscheduleEndpoint
  , postsubscriptionschedulesscheduleEndpoint
  , postsubscriptionschedulesschedulecancelEndpoint
  , postsubscriptionschedulesschedulereleaseEndpoint
  ]

subscriptionSchedulesEndpointMap :: [(Text, StripeEndpoint)]
subscriptionSchedulesEndpointMap =
  [ ("GetSubscriptionSchedules", getsubscriptionschedulesEndpoint)
  , ("PostSubscriptionSchedules", postsubscriptionschedulesEndpoint)
  , ("GetSubscriptionSchedulesSchedule", getsubscriptionschedulesscheduleEndpoint)
  , ("PostSubscriptionSchedulesSchedule", postsubscriptionschedulesscheduleEndpoint)
  , ("PostSubscriptionSchedulesScheduleCancel", postsubscriptionschedulesschedulecancelEndpoint)
  , ("PostSubscriptionSchedulesScheduleRelease", postsubscriptionschedulesschedulereleaseEndpoint)
  ]
