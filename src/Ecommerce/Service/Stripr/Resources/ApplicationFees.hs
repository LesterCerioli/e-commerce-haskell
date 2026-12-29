{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.ApplicationFees
  ( getapplicationfees
  , getapplicationfeesfeerefundsid
  , postapplicationfeesfeerefundsid
  , getapplicationfeesid
  , postapplicationfeesidrefund
  , getapplicationfeesidrefunds
  , postapplicationfeesidrefunds
  , applicationFeesEndpoints
  , applicationFeesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getapplicationfeesEndpoint :: StripeEndpoint
getapplicationfeesEndpoint = StripeEndpoint
  { endpointResource = "application_fees"
  , endpointName = "GetApplicationFees"
  , endpointMethod = "GET"
  , endpointPath = "/v1/application_fees"
  , endpointTable = "stripe_get_application_fees"
  }

-- | List all application fees
getapplicationfees :: AppEnv -> StripeCall -> IO (Either Text Value)
getapplicationfees env call = runStripeRequest env getapplicationfeesEndpoint call

getapplicationfeesfeerefundsidEndpoint :: StripeEndpoint
getapplicationfeesfeerefundsidEndpoint = StripeEndpoint
  { endpointResource = "application_fees"
  , endpointName = "GetApplicationFeesFeeRefundsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/application_fees/{fee}/refunds/{id}"
  , endpointTable = "stripe_get_application_fees_fee_refunds_id"
  }

-- | Retrieve an application fee refund
getapplicationfeesfeerefundsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getapplicationfeesfeerefundsid env call = runStripeRequest env getapplicationfeesfeerefundsidEndpoint call

postapplicationfeesfeerefundsidEndpoint :: StripeEndpoint
postapplicationfeesfeerefundsidEndpoint = StripeEndpoint
  { endpointResource = "application_fees"
  , endpointName = "PostApplicationFeesFeeRefundsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/application_fees/{fee}/refunds/{id}"
  , endpointTable = "stripe_post_application_fees_fee_refunds_id"
  }

-- | Update an application fee refund
postapplicationfeesfeerefundsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postapplicationfeesfeerefundsid env call = runStripeRequest env postapplicationfeesfeerefundsidEndpoint call

getapplicationfeesidEndpoint :: StripeEndpoint
getapplicationfeesidEndpoint = StripeEndpoint
  { endpointResource = "application_fees"
  , endpointName = "GetApplicationFeesId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/application_fees/{id}"
  , endpointTable = "stripe_get_application_fees_id"
  }

-- | Retrieve an application fee
getapplicationfeesid :: AppEnv -> StripeCall -> IO (Either Text Value)
getapplicationfeesid env call = runStripeRequest env getapplicationfeesidEndpoint call

postapplicationfeesidrefundEndpoint :: StripeEndpoint
postapplicationfeesidrefundEndpoint = StripeEndpoint
  { endpointResource = "application_fees"
  , endpointName = "PostApplicationFeesIdRefund"
  , endpointMethod = "POST"
  , endpointPath = "/v1/application_fees/{id}/refund"
  , endpointTable = "stripe_post_application_fees_id_refund"
  }

postapplicationfeesidrefund :: AppEnv -> StripeCall -> IO (Either Text Value)
postapplicationfeesidrefund env call = runStripeRequest env postapplicationfeesidrefundEndpoint call

getapplicationfeesidrefundsEndpoint :: StripeEndpoint
getapplicationfeesidrefundsEndpoint = StripeEndpoint
  { endpointResource = "application_fees"
  , endpointName = "GetApplicationFeesIdRefunds"
  , endpointMethod = "GET"
  , endpointPath = "/v1/application_fees/{id}/refunds"
  , endpointTable = "stripe_get_application_fees_id_refunds"
  }

-- | List all application fee refunds
getapplicationfeesidrefunds :: AppEnv -> StripeCall -> IO (Either Text Value)
getapplicationfeesidrefunds env call = runStripeRequest env getapplicationfeesidrefundsEndpoint call

postapplicationfeesidrefundsEndpoint :: StripeEndpoint
postapplicationfeesidrefundsEndpoint = StripeEndpoint
  { endpointResource = "application_fees"
  , endpointName = "PostApplicationFeesIdRefunds"
  , endpointMethod = "POST"
  , endpointPath = "/v1/application_fees/{id}/refunds"
  , endpointTable = "stripe_post_application_fees_id_refunds"
  }

-- | Create an application fee refund
postapplicationfeesidrefunds :: AppEnv -> StripeCall -> IO (Either Text Value)
postapplicationfeesidrefunds env call = runStripeRequest env postapplicationfeesidrefundsEndpoint call

applicationFeesEndpoints :: [StripeEndpoint]
applicationFeesEndpoints =
  [ getapplicationfeesEndpoint
  , getapplicationfeesfeerefundsidEndpoint
  , postapplicationfeesfeerefundsidEndpoint
  , getapplicationfeesidEndpoint
  , postapplicationfeesidrefundEndpoint
  , getapplicationfeesidrefundsEndpoint
  , postapplicationfeesidrefundsEndpoint
  ]

applicationFeesEndpointMap :: [(Text, StripeEndpoint)]
applicationFeesEndpointMap =
  [ ("GetApplicationFees", getapplicationfeesEndpoint)
  , ("GetApplicationFeesFeeRefundsId", getapplicationfeesfeerefundsidEndpoint)
  , ("PostApplicationFeesFeeRefundsId", postapplicationfeesfeerefundsidEndpoint)
  , ("GetApplicationFeesId", getapplicationfeesidEndpoint)
  , ("PostApplicationFeesIdRefund", postapplicationfeesidrefundEndpoint)
  , ("GetApplicationFeesIdRefunds", getapplicationfeesidrefundsEndpoint)
  , ("PostApplicationFeesIdRefunds", postapplicationfeesidrefundsEndpoint)
  ]
