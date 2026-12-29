{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Identity
  ( getidentityverificationreports
  , getidentityverificationreportsreport
  , getidentityverificationsessions
  , postidentityverificationsessions
  , getidentityverificationsessionssession
  , postidentityverificationsessionssession
  , postidentityverificationsessionssessioncancel
  , postidentityverificationsessionssessionredact
  , identityEndpoints
  , identityEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getidentityverificationreportsEndpoint :: StripeEndpoint
getidentityverificationreportsEndpoint = StripeEndpoint
  { endpointResource = "identity"
  , endpointName = "GetIdentityVerificationReports"
  , endpointMethod = "GET"
  , endpointPath = "/v1/identity/verification_reports"
  , endpointTable = "stripe_get_identity_verification_reports"
  }

-- | List VerificationReports
getidentityverificationreports :: AppEnv -> StripeCall -> IO (Either Text Value)
getidentityverificationreports env call = runStripeRequest env getidentityverificationreportsEndpoint call

getidentityverificationreportsreportEndpoint :: StripeEndpoint
getidentityverificationreportsreportEndpoint = StripeEndpoint
  { endpointResource = "identity"
  , endpointName = "GetIdentityVerificationReportsReport"
  , endpointMethod = "GET"
  , endpointPath = "/v1/identity/verification_reports/{report}"
  , endpointTable = "stripe_get_identity_verification_reports_report"
  }

-- | Retrieve a VerificationReport
getidentityverificationreportsreport :: AppEnv -> StripeCall -> IO (Either Text Value)
getidentityverificationreportsreport env call = runStripeRequest env getidentityverificationreportsreportEndpoint call

getidentityverificationsessionsEndpoint :: StripeEndpoint
getidentityverificationsessionsEndpoint = StripeEndpoint
  { endpointResource = "identity"
  , endpointName = "GetIdentityVerificationSessions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/identity/verification_sessions"
  , endpointTable = "stripe_get_identity_verification_sessions"
  }

-- | List VerificationSessions
getidentityverificationsessions :: AppEnv -> StripeCall -> IO (Either Text Value)
getidentityverificationsessions env call = runStripeRequest env getidentityverificationsessionsEndpoint call

postidentityverificationsessionsEndpoint :: StripeEndpoint
postidentityverificationsessionsEndpoint = StripeEndpoint
  { endpointResource = "identity"
  , endpointName = "PostIdentityVerificationSessions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/identity/verification_sessions"
  , endpointTable = "stripe_post_identity_verification_sessions"
  }

-- | Create a VerificationSession
postidentityverificationsessions :: AppEnv -> StripeCall -> IO (Either Text Value)
postidentityverificationsessions env call = runStripeRequest env postidentityverificationsessionsEndpoint call

getidentityverificationsessionssessionEndpoint :: StripeEndpoint
getidentityverificationsessionssessionEndpoint = StripeEndpoint
  { endpointResource = "identity"
  , endpointName = "GetIdentityVerificationSessionsSession"
  , endpointMethod = "GET"
  , endpointPath = "/v1/identity/verification_sessions/{session}"
  , endpointTable = "stripe_get_identity_verification_sessions_session"
  }

-- | Retrieve a VerificationSession
getidentityverificationsessionssession :: AppEnv -> StripeCall -> IO (Either Text Value)
getidentityverificationsessionssession env call = runStripeRequest env getidentityverificationsessionssessionEndpoint call

postidentityverificationsessionssessionEndpoint :: StripeEndpoint
postidentityverificationsessionssessionEndpoint = StripeEndpoint
  { endpointResource = "identity"
  , endpointName = "PostIdentityVerificationSessionsSession"
  , endpointMethod = "POST"
  , endpointPath = "/v1/identity/verification_sessions/{session}"
  , endpointTable = "stripe_post_identity_verification_sessions_session"
  }

-- | Update a VerificationSession
postidentityverificationsessionssession :: AppEnv -> StripeCall -> IO (Either Text Value)
postidentityverificationsessionssession env call = runStripeRequest env postidentityverificationsessionssessionEndpoint call

postidentityverificationsessionssessioncancelEndpoint :: StripeEndpoint
postidentityverificationsessionssessioncancelEndpoint = StripeEndpoint
  { endpointResource = "identity"
  , endpointName = "PostIdentityVerificationSessionsSessionCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/identity/verification_sessions/{session}/cancel"
  , endpointTable = "stripe_post_identity_verification_sessions_session_cancel"
  }

-- | Cancel a VerificationSession
postidentityverificationsessionssessioncancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postidentityverificationsessionssessioncancel env call = runStripeRequest env postidentityverificationsessionssessioncancelEndpoint call

postidentityverificationsessionssessionredactEndpoint :: StripeEndpoint
postidentityverificationsessionssessionredactEndpoint = StripeEndpoint
  { endpointResource = "identity"
  , endpointName = "PostIdentityVerificationSessionsSessionRedact"
  , endpointMethod = "POST"
  , endpointPath = "/v1/identity/verification_sessions/{session}/redact"
  , endpointTable = "stripe_post_identity_verification_sessions_session_redact"
  }

-- | Redact a VerificationSession
postidentityverificationsessionssessionredact :: AppEnv -> StripeCall -> IO (Either Text Value)
postidentityverificationsessionssessionredact env call = runStripeRequest env postidentityverificationsessionssessionredactEndpoint call

identityEndpoints :: [StripeEndpoint]
identityEndpoints =
  [ getidentityverificationreportsEndpoint
  , getidentityverificationreportsreportEndpoint
  , getidentityverificationsessionsEndpoint
  , postidentityverificationsessionsEndpoint
  , getidentityverificationsessionssessionEndpoint
  , postidentityverificationsessionssessionEndpoint
  , postidentityverificationsessionssessioncancelEndpoint
  , postidentityverificationsessionssessionredactEndpoint
  ]

identityEndpointMap :: [(Text, StripeEndpoint)]
identityEndpointMap =
  [ ("GetIdentityVerificationReports", getidentityverificationreportsEndpoint)
  , ("GetIdentityVerificationReportsReport", getidentityverificationreportsreportEndpoint)
  , ("GetIdentityVerificationSessions", getidentityverificationsessionsEndpoint)
  , ("PostIdentityVerificationSessions", postidentityverificationsessionsEndpoint)
  , ("GetIdentityVerificationSessionsSession", getidentityverificationsessionssessionEndpoint)
  , ("PostIdentityVerificationSessionsSession", postidentityverificationsessionssessionEndpoint)
  , ("PostIdentityVerificationSessionsSessionCancel", postidentityverificationsessionssessioncancelEndpoint)
  , ("PostIdentityVerificationSessionsSessionRedact", postidentityverificationsessionssessionredactEndpoint)
  ]
