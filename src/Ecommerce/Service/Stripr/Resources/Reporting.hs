{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Reporting
  ( getreportingreportruns
  , postreportingreportruns
  , getreportingreportrunsreportrun
  , getreportingreporttypes
  , getreportingreporttypesreporttype
  , reportingEndpoints
  , reportingEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getreportingreportrunsEndpoint :: StripeEndpoint
getreportingreportrunsEndpoint = StripeEndpoint
  { endpointResource = "reporting"
  , endpointName = "GetReportingReportRuns"
  , endpointMethod = "GET"
  , endpointPath = "/v1/reporting/report_runs"
  , endpointTable = "stripe_get_reporting_report_runs"
  }

-- | List all Report Runs
getreportingreportruns :: AppEnv -> StripeCall -> IO (Either Text Value)
getreportingreportruns env call = runStripeRequest env getreportingreportrunsEndpoint call

postreportingreportrunsEndpoint :: StripeEndpoint
postreportingreportrunsEndpoint = StripeEndpoint
  { endpointResource = "reporting"
  , endpointName = "PostReportingReportRuns"
  , endpointMethod = "POST"
  , endpointPath = "/v1/reporting/report_runs"
  , endpointTable = "stripe_post_reporting_report_runs"
  }

-- | Create a Report Run
postreportingreportruns :: AppEnv -> StripeCall -> IO (Either Text Value)
postreportingreportruns env call = runStripeRequest env postreportingreportrunsEndpoint call

getreportingreportrunsreportrunEndpoint :: StripeEndpoint
getreportingreportrunsreportrunEndpoint = StripeEndpoint
  { endpointResource = "reporting"
  , endpointName = "GetReportingReportRunsReportRun"
  , endpointMethod = "GET"
  , endpointPath = "/v1/reporting/report_runs/{report_run}"
  , endpointTable = "stripe_get_reporting_report_runs_report_run"
  }

-- | Retrieve a Report Run
getreportingreportrunsreportrun :: AppEnv -> StripeCall -> IO (Either Text Value)
getreportingreportrunsreportrun env call = runStripeRequest env getreportingreportrunsreportrunEndpoint call

getreportingreporttypesEndpoint :: StripeEndpoint
getreportingreporttypesEndpoint = StripeEndpoint
  { endpointResource = "reporting"
  , endpointName = "GetReportingReportTypes"
  , endpointMethod = "GET"
  , endpointPath = "/v1/reporting/report_types"
  , endpointTable = "stripe_get_reporting_report_types"
  }

-- | List all Report Types
getreportingreporttypes :: AppEnv -> StripeCall -> IO (Either Text Value)
getreportingreporttypes env call = runStripeRequest env getreportingreporttypesEndpoint call

getreportingreporttypesreporttypeEndpoint :: StripeEndpoint
getreportingreporttypesreporttypeEndpoint = StripeEndpoint
  { endpointResource = "reporting"
  , endpointName = "GetReportingReportTypesReportType"
  , endpointMethod = "GET"
  , endpointPath = "/v1/reporting/report_types/{report_type}"
  , endpointTable = "stripe_get_reporting_report_types_report_type"
  }

-- | Retrieve a Report Type
getreportingreporttypesreporttype :: AppEnv -> StripeCall -> IO (Either Text Value)
getreportingreporttypesreporttype env call = runStripeRequest env getreportingreporttypesreporttypeEndpoint call

reportingEndpoints :: [StripeEndpoint]
reportingEndpoints =
  [ getreportingreportrunsEndpoint
  , postreportingreportrunsEndpoint
  , getreportingreportrunsreportrunEndpoint
  , getreportingreporttypesEndpoint
  , getreportingreporttypesreporttypeEndpoint
  ]

reportingEndpointMap :: [(Text, StripeEndpoint)]
reportingEndpointMap =
  [ ("GetReportingReportRuns", getreportingreportrunsEndpoint)
  , ("PostReportingReportRuns", postreportingreportrunsEndpoint)
  , ("GetReportingReportRunsReportRun", getreportingreportrunsreportrunEndpoint)
  , ("GetReportingReportTypes", getreportingreporttypesEndpoint)
  , ("GetReportingReportTypesReportType", getreportingreporttypesreporttypeEndpoint)
  ]
