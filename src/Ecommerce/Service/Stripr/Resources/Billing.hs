{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Billing
  ( getbillingalerts
  , postbillingalerts
  , getbillingalertsid
  , postbillingalertsidactivate
  , postbillingalertsidarchive
  , postbillingalertsiddeactivate
  , getbillingcreditbalancesummary
  , getbillingcreditbalancetransactions
  , getbillingcreditbalancetransactionsid
  , getbillingcreditgrants
  , postbillingcreditgrants
  , getbillingcreditgrantsid
  , postbillingcreditgrantsid
  , postbillingcreditgrantsidexpire
  , postbillingcreditgrantsidvoid
  , getbillingfeedbackoptions
  , postbillingfeedbackoptions
  , getbillingfeedbackoptionsid
  , postbillingfeedbackoptionsid
  , postbillingfeedbackoptionsiddeactivate
  , postbillingmetereventadjustments
  , postbillingmeterevents
  , getbillingmeters
  , postbillingmeters
  , getbillingmetersid
  , postbillingmetersid
  , postbillingmetersiddeactivate
  , getbillingmetersideventsummaries
  , postbillingmetersidreactivate
  , billingEndpoints
  , billingEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getbillingalertsEndpoint :: StripeEndpoint
getbillingalertsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingAlerts"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/alerts"
  , endpointTable = "stripe_get_billing_alerts"
  }

-- | List billing alerts
getbillingalerts :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingalerts env call = runStripeRequest env getbillingalertsEndpoint call

postbillingalertsEndpoint :: StripeEndpoint
postbillingalertsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingAlerts"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/alerts"
  , endpointTable = "stripe_post_billing_alerts"
  }

-- | Create a billing alert
postbillingalerts :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingalerts env call = runStripeRequest env postbillingalertsEndpoint call

getbillingalertsidEndpoint :: StripeEndpoint
getbillingalertsidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingAlertsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/alerts/{id}"
  , endpointTable = "stripe_get_billing_alerts_id"
  }

-- | Retrieve a billing alert
getbillingalertsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingalertsid env call = runStripeRequest env getbillingalertsidEndpoint call

postbillingalertsidactivateEndpoint :: StripeEndpoint
postbillingalertsidactivateEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingAlertsIdActivate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/alerts/{id}/activate"
  , endpointTable = "stripe_post_billing_alerts_id_activate"
  }

-- | Activate a billing alert
postbillingalertsidactivate :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingalertsidactivate env call = runStripeRequest env postbillingalertsidactivateEndpoint call

postbillingalertsidarchiveEndpoint :: StripeEndpoint
postbillingalertsidarchiveEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingAlertsIdArchive"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/alerts/{id}/archive"
  , endpointTable = "stripe_post_billing_alerts_id_archive"
  }

-- | Archive a billing alert
postbillingalertsidarchive :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingalertsidarchive env call = runStripeRequest env postbillingalertsidarchiveEndpoint call

postbillingalertsiddeactivateEndpoint :: StripeEndpoint
postbillingalertsiddeactivateEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingAlertsIdDeactivate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/alerts/{id}/deactivate"
  , endpointTable = "stripe_post_billing_alerts_id_deactivate"
  }

-- | Deactivate a billing alert
postbillingalertsiddeactivate :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingalertsiddeactivate env call = runStripeRequest env postbillingalertsiddeactivateEndpoint call

getbillingcreditbalancesummaryEndpoint :: StripeEndpoint
getbillingcreditbalancesummaryEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingCreditBalanceSummary"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/credit_balance_summary"
  , endpointTable = "stripe_get_billing_credit_balance_summary"
  }

-- | Retrieve the credit balance summary for a customer
getbillingcreditbalancesummary :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingcreditbalancesummary env call = runStripeRequest env getbillingcreditbalancesummaryEndpoint call

getbillingcreditbalancetransactionsEndpoint :: StripeEndpoint
getbillingcreditbalancetransactionsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingCreditBalanceTransactions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/credit_balance_transactions"
  , endpointTable = "stripe_get_billing_credit_balance_transactions"
  }

-- | List credit balance transactions
getbillingcreditbalancetransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingcreditbalancetransactions env call = runStripeRequest env getbillingcreditbalancetransactionsEndpoint call

getbillingcreditbalancetransactionsidEndpoint :: StripeEndpoint
getbillingcreditbalancetransactionsidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingCreditBalanceTransactionsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/credit_balance_transactions/{id}"
  , endpointTable = "stripe_get_billing_credit_balance_transactions_id"
  }

-- | Retrieve a credit balance transaction
getbillingcreditbalancetransactionsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingcreditbalancetransactionsid env call = runStripeRequest env getbillingcreditbalancetransactionsidEndpoint call

getbillingcreditgrantsEndpoint :: StripeEndpoint
getbillingcreditgrantsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingCreditGrants"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/credit_grants"
  , endpointTable = "stripe_get_billing_credit_grants"
  }

-- | List credit grants
getbillingcreditgrants :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingcreditgrants env call = runStripeRequest env getbillingcreditgrantsEndpoint call

postbillingcreditgrantsEndpoint :: StripeEndpoint
postbillingcreditgrantsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingCreditGrants"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/credit_grants"
  , endpointTable = "stripe_post_billing_credit_grants"
  }

-- | Create a credit grant
postbillingcreditgrants :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingcreditgrants env call = runStripeRequest env postbillingcreditgrantsEndpoint call

getbillingcreditgrantsidEndpoint :: StripeEndpoint
getbillingcreditgrantsidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingCreditGrantsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/credit_grants/{id}"
  , endpointTable = "stripe_get_billing_credit_grants_id"
  }

-- | Retrieve a credit grant
getbillingcreditgrantsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingcreditgrantsid env call = runStripeRequest env getbillingcreditgrantsidEndpoint call

postbillingcreditgrantsidEndpoint :: StripeEndpoint
postbillingcreditgrantsidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingCreditGrantsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/credit_grants/{id}"
  , endpointTable = "stripe_post_billing_credit_grants_id"
  }

-- | Update a credit grant
postbillingcreditgrantsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingcreditgrantsid env call = runStripeRequest env postbillingcreditgrantsidEndpoint call

postbillingcreditgrantsidexpireEndpoint :: StripeEndpoint
postbillingcreditgrantsidexpireEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingCreditGrantsIdExpire"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/credit_grants/{id}/expire"
  , endpointTable = "stripe_post_billing_credit_grants_id_expire"
  }

-- | Expire a credit grant
postbillingcreditgrantsidexpire :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingcreditgrantsidexpire env call = runStripeRequest env postbillingcreditgrantsidexpireEndpoint call

postbillingcreditgrantsidvoidEndpoint :: StripeEndpoint
postbillingcreditgrantsidvoidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingCreditGrantsIdVoid"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/credit_grants/{id}/void"
  , endpointTable = "stripe_post_billing_credit_grants_id_void"
  }

-- | Void a credit grant
postbillingcreditgrantsidvoid :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingcreditgrantsidvoid env call = runStripeRequest env postbillingcreditgrantsidvoidEndpoint call

getbillingfeedbackoptionsEndpoint :: StripeEndpoint
getbillingfeedbackoptionsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingFeedbackOptions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/feedback_options"
  , endpointTable = "stripe_get_billing_feedback_options"
  }

-- | List all feedback options
getbillingfeedbackoptions :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingfeedbackoptions env call = runStripeRequest env getbillingfeedbackoptionsEndpoint call

postbillingfeedbackoptionsEndpoint :: StripeEndpoint
postbillingfeedbackoptionsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingFeedbackOptions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/feedback_options"
  , endpointTable = "stripe_post_billing_feedback_options"
  }

-- | Create a feedback option
postbillingfeedbackoptions :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingfeedbackoptions env call = runStripeRequest env postbillingfeedbackoptionsEndpoint call

getbillingfeedbackoptionsidEndpoint :: StripeEndpoint
getbillingfeedbackoptionsidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingFeedbackOptionsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/feedback_options/{id}"
  , endpointTable = "stripe_get_billing_feedback_options_id"
  }

-- | Retrieve a feedback option
getbillingfeedbackoptionsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingfeedbackoptionsid env call = runStripeRequest env getbillingfeedbackoptionsidEndpoint call

postbillingfeedbackoptionsidEndpoint :: StripeEndpoint
postbillingfeedbackoptionsidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingFeedbackOptionsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/feedback_options/{id}"
  , endpointTable = "stripe_post_billing_feedback_options_id"
  }

-- | Update a feedback option
postbillingfeedbackoptionsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingfeedbackoptionsid env call = runStripeRequest env postbillingfeedbackoptionsidEndpoint call

postbillingfeedbackoptionsiddeactivateEndpoint :: StripeEndpoint
postbillingfeedbackoptionsiddeactivateEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingFeedbackOptionsIdDeactivate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/feedback_options/{id}/deactivate"
  , endpointTable = "stripe_post_billing_feedback_options_id_deactivate"
  }

-- | Deactivate a feedback option
postbillingfeedbackoptionsiddeactivate :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingfeedbackoptionsiddeactivate env call = runStripeRequest env postbillingfeedbackoptionsiddeactivateEndpoint call

postbillingmetereventadjustmentsEndpoint :: StripeEndpoint
postbillingmetereventadjustmentsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingMeterEventAdjustments"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/meter_event_adjustments"
  , endpointTable = "stripe_post_billing_meter_event_adjustments"
  }

-- | Create a billing meter event adjustment
postbillingmetereventadjustments :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingmetereventadjustments env call = runStripeRequest env postbillingmetereventadjustmentsEndpoint call

postbillingmetereventsEndpoint :: StripeEndpoint
postbillingmetereventsEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingMeterEvents"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/meter_events"
  , endpointTable = "stripe_post_billing_meter_events"
  }

-- | Create a billing meter event
postbillingmeterevents :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingmeterevents env call = runStripeRequest env postbillingmetereventsEndpoint call

getbillingmetersEndpoint :: StripeEndpoint
getbillingmetersEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingMeters"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/meters"
  , endpointTable = "stripe_get_billing_meters"
  }

-- | List billing meters
getbillingmeters :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingmeters env call = runStripeRequest env getbillingmetersEndpoint call

postbillingmetersEndpoint :: StripeEndpoint
postbillingmetersEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingMeters"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/meters"
  , endpointTable = "stripe_post_billing_meters"
  }

-- | Create a billing meter
postbillingmeters :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingmeters env call = runStripeRequest env postbillingmetersEndpoint call

getbillingmetersidEndpoint :: StripeEndpoint
getbillingmetersidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingMetersId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/meters/{id}"
  , endpointTable = "stripe_get_billing_meters_id"
  }

-- | Retrieve a billing meter
getbillingmetersid :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingmetersid env call = runStripeRequest env getbillingmetersidEndpoint call

postbillingmetersidEndpoint :: StripeEndpoint
postbillingmetersidEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingMetersId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/meters/{id}"
  , endpointTable = "stripe_post_billing_meters_id"
  }

-- | Update a billing meter
postbillingmetersid :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingmetersid env call = runStripeRequest env postbillingmetersidEndpoint call

postbillingmetersiddeactivateEndpoint :: StripeEndpoint
postbillingmetersiddeactivateEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingMetersIdDeactivate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/meters/{id}/deactivate"
  , endpointTable = "stripe_post_billing_meters_id_deactivate"
  }

-- | Deactivate a billing meter
postbillingmetersiddeactivate :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingmetersiddeactivate env call = runStripeRequest env postbillingmetersiddeactivateEndpoint call

getbillingmetersideventsummariesEndpoint :: StripeEndpoint
getbillingmetersideventsummariesEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "GetBillingMetersIdEventSummaries"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing/meters/{id}/event_summaries"
  , endpointTable = "stripe_get_billing_meters_id_event_summaries"
  }

-- | List billing meter event summaries
getbillingmetersideventsummaries :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingmetersideventsummaries env call = runStripeRequest env getbillingmetersideventsummariesEndpoint call

postbillingmetersidreactivateEndpoint :: StripeEndpoint
postbillingmetersidreactivateEndpoint = StripeEndpoint
  { endpointResource = "billing"
  , endpointName = "PostBillingMetersIdReactivate"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing/meters/{id}/reactivate"
  , endpointTable = "stripe_post_billing_meters_id_reactivate"
  }

-- | Reactivate a billing meter
postbillingmetersidreactivate :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingmetersidreactivate env call = runStripeRequest env postbillingmetersidreactivateEndpoint call

billingEndpoints :: [StripeEndpoint]
billingEndpoints =
  [ getbillingalertsEndpoint
  , postbillingalertsEndpoint
  , getbillingalertsidEndpoint
  , postbillingalertsidactivateEndpoint
  , postbillingalertsidarchiveEndpoint
  , postbillingalertsiddeactivateEndpoint
  , getbillingcreditbalancesummaryEndpoint
  , getbillingcreditbalancetransactionsEndpoint
  , getbillingcreditbalancetransactionsidEndpoint
  , getbillingcreditgrantsEndpoint
  , postbillingcreditgrantsEndpoint
  , getbillingcreditgrantsidEndpoint
  , postbillingcreditgrantsidEndpoint
  , postbillingcreditgrantsidexpireEndpoint
  , postbillingcreditgrantsidvoidEndpoint
  , getbillingfeedbackoptionsEndpoint
  , postbillingfeedbackoptionsEndpoint
  , getbillingfeedbackoptionsidEndpoint
  , postbillingfeedbackoptionsidEndpoint
  , postbillingfeedbackoptionsiddeactivateEndpoint
  , postbillingmetereventadjustmentsEndpoint
  , postbillingmetereventsEndpoint
  , getbillingmetersEndpoint
  , postbillingmetersEndpoint
  , getbillingmetersidEndpoint
  , postbillingmetersidEndpoint
  , postbillingmetersiddeactivateEndpoint
  , getbillingmetersideventsummariesEndpoint
  , postbillingmetersidreactivateEndpoint
  ]

billingEndpointMap :: [(Text, StripeEndpoint)]
billingEndpointMap =
  [ ("GetBillingAlerts", getbillingalertsEndpoint)
  , ("PostBillingAlerts", postbillingalertsEndpoint)
  , ("GetBillingAlertsId", getbillingalertsidEndpoint)
  , ("PostBillingAlertsIdActivate", postbillingalertsidactivateEndpoint)
  , ("PostBillingAlertsIdArchive", postbillingalertsidarchiveEndpoint)
  , ("PostBillingAlertsIdDeactivate", postbillingalertsiddeactivateEndpoint)
  , ("GetBillingCreditBalanceSummary", getbillingcreditbalancesummaryEndpoint)
  , ("GetBillingCreditBalanceTransactions", getbillingcreditbalancetransactionsEndpoint)
  , ("GetBillingCreditBalanceTransactionsId", getbillingcreditbalancetransactionsidEndpoint)
  , ("GetBillingCreditGrants", getbillingcreditgrantsEndpoint)
  , ("PostBillingCreditGrants", postbillingcreditgrantsEndpoint)
  , ("GetBillingCreditGrantsId", getbillingcreditgrantsidEndpoint)
  , ("PostBillingCreditGrantsId", postbillingcreditgrantsidEndpoint)
  , ("PostBillingCreditGrantsIdExpire", postbillingcreditgrantsidexpireEndpoint)
  , ("PostBillingCreditGrantsIdVoid", postbillingcreditgrantsidvoidEndpoint)
  , ("GetBillingFeedbackOptions", getbillingfeedbackoptionsEndpoint)
  , ("PostBillingFeedbackOptions", postbillingfeedbackoptionsEndpoint)
  , ("GetBillingFeedbackOptionsId", getbillingfeedbackoptionsidEndpoint)
  , ("PostBillingFeedbackOptionsId", postbillingfeedbackoptionsidEndpoint)
  , ("PostBillingFeedbackOptionsIdDeactivate", postbillingfeedbackoptionsiddeactivateEndpoint)
  , ("PostBillingMeterEventAdjustments", postbillingmetereventadjustmentsEndpoint)
  , ("PostBillingMeterEvents", postbillingmetereventsEndpoint)
  , ("GetBillingMeters", getbillingmetersEndpoint)
  , ("PostBillingMeters", postbillingmetersEndpoint)
  , ("GetBillingMetersId", getbillingmetersidEndpoint)
  , ("PostBillingMetersId", postbillingmetersidEndpoint)
  , ("PostBillingMetersIdDeactivate", postbillingmetersiddeactivateEndpoint)
  , ("GetBillingMetersIdEventSummaries", getbillingmetersideventsummariesEndpoint)
  , ("PostBillingMetersIdReactivate", postbillingmetersidreactivateEndpoint)
  ]
