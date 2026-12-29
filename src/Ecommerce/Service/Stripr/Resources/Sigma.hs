{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Sigma
  ( postsigmasavedqueriesid
  , getsigmascheduledqueryruns
  , getsigmascheduledqueryrunsscheduledqueryrun
  , sigmaEndpoints
  , sigmaEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

postsigmasavedqueriesidEndpoint :: StripeEndpoint
postsigmasavedqueriesidEndpoint = StripeEndpoint
  { endpointResource = "sigma"
  , endpointName = "PostSigmaSavedQueriesId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/sigma/saved_queries/{id}"
  , endpointTable = "stripe_post_sigma_saved_queries_id"
  }

-- | Update an existing Sigma Query
postsigmasavedqueriesid :: AppEnv -> StripeCall -> IO (Either Text Value)
postsigmasavedqueriesid env call = runStripeRequest env postsigmasavedqueriesidEndpoint call

getsigmascheduledqueryrunsEndpoint :: StripeEndpoint
getsigmascheduledqueryrunsEndpoint = StripeEndpoint
  { endpointResource = "sigma"
  , endpointName = "GetSigmaScheduledQueryRuns"
  , endpointMethod = "GET"
  , endpointPath = "/v1/sigma/scheduled_query_runs"
  , endpointTable = "stripe_get_sigma_scheduled_query_runs"
  }

-- | List all scheduled query runs
getsigmascheduledqueryruns :: AppEnv -> StripeCall -> IO (Either Text Value)
getsigmascheduledqueryruns env call = runStripeRequest env getsigmascheduledqueryrunsEndpoint call

getsigmascheduledqueryrunsscheduledqueryrunEndpoint :: StripeEndpoint
getsigmascheduledqueryrunsscheduledqueryrunEndpoint = StripeEndpoint
  { endpointResource = "sigma"
  , endpointName = "GetSigmaScheduledQueryRunsScheduledQueryRun"
  , endpointMethod = "GET"
  , endpointPath = "/v1/sigma/scheduled_query_runs/{scheduled_query_run}"
  , endpointTable = "stripe_get_sigma_scheduled_query_runs_scheduled_query_run"
  }

-- | Retrieve a scheduled query run
getsigmascheduledqueryrunsscheduledqueryrun :: AppEnv -> StripeCall -> IO (Either Text Value)
getsigmascheduledqueryrunsscheduledqueryrun env call = runStripeRequest env getsigmascheduledqueryrunsscheduledqueryrunEndpoint call

sigmaEndpoints :: [StripeEndpoint]
sigmaEndpoints =
  [ postsigmasavedqueriesidEndpoint
  , getsigmascheduledqueryrunsEndpoint
  , getsigmascheduledqueryrunsscheduledqueryrunEndpoint
  ]

sigmaEndpointMap :: [(Text, StripeEndpoint)]
sigmaEndpointMap =
  [ ("PostSigmaSavedQueriesId", postsigmasavedqueriesidEndpoint)
  , ("GetSigmaScheduledQueryRuns", getsigmascheduledqueryrunsEndpoint)
  , ("GetSigmaScheduledQueryRunsScheduledQueryRun", getsigmascheduledqueryrunsscheduledqueryrunEndpoint)
  ]
