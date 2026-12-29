{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Refunds
  ( getrefunds
  , postrefunds
  , getrefundsrefund
  , postrefundsrefund
  , postrefundsrefundcancel
  , refundsEndpoints
  , refundsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getrefundsEndpoint :: StripeEndpoint
getrefundsEndpoint = StripeEndpoint
  { endpointResource = "refunds"
  , endpointName = "GetRefunds"
  , endpointMethod = "GET"
  , endpointPath = "/v1/refunds"
  , endpointTable = "stripe_get_refunds"
  }

-- | List all refunds
getrefunds :: AppEnv -> StripeCall -> IO (Either Text Value)
getrefunds env call = runStripeRequest env getrefundsEndpoint call

postrefundsEndpoint :: StripeEndpoint
postrefundsEndpoint = StripeEndpoint
  { endpointResource = "refunds"
  , endpointName = "PostRefunds"
  , endpointMethod = "POST"
  , endpointPath = "/v1/refunds"
  , endpointTable = "stripe_post_refunds"
  }

-- | Create a refund
postrefunds :: AppEnv -> StripeCall -> IO (Either Text Value)
postrefunds env call = runStripeRequest env postrefundsEndpoint call

getrefundsrefundEndpoint :: StripeEndpoint
getrefundsrefundEndpoint = StripeEndpoint
  { endpointResource = "refunds"
  , endpointName = "GetRefundsRefund"
  , endpointMethod = "GET"
  , endpointPath = "/v1/refunds/{refund}"
  , endpointTable = "stripe_get_refunds_refund"
  }

-- | Retrieve a refund
getrefundsrefund :: AppEnv -> StripeCall -> IO (Either Text Value)
getrefundsrefund env call = runStripeRequest env getrefundsrefundEndpoint call

postrefundsrefundEndpoint :: StripeEndpoint
postrefundsrefundEndpoint = StripeEndpoint
  { endpointResource = "refunds"
  , endpointName = "PostRefundsRefund"
  , endpointMethod = "POST"
  , endpointPath = "/v1/refunds/{refund}"
  , endpointTable = "stripe_post_refunds_refund"
  }

-- | Update a refund
postrefundsrefund :: AppEnv -> StripeCall -> IO (Either Text Value)
postrefundsrefund env call = runStripeRequest env postrefundsrefundEndpoint call

postrefundsrefundcancelEndpoint :: StripeEndpoint
postrefundsrefundcancelEndpoint = StripeEndpoint
  { endpointResource = "refunds"
  , endpointName = "PostRefundsRefundCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/refunds/{refund}/cancel"
  , endpointTable = "stripe_post_refunds_refund_cancel"
  }

-- | Cancel a refund
postrefundsrefundcancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postrefundsrefundcancel env call = runStripeRequest env postrefundsrefundcancelEndpoint call

refundsEndpoints :: [StripeEndpoint]
refundsEndpoints =
  [ getrefundsEndpoint
  , postrefundsEndpoint
  , getrefundsrefundEndpoint
  , postrefundsrefundEndpoint
  , postrefundsrefundcancelEndpoint
  ]

refundsEndpointMap :: [(Text, StripeEndpoint)]
refundsEndpointMap =
  [ ("GetRefunds", getrefundsEndpoint)
  , ("PostRefunds", postrefundsEndpoint)
  , ("GetRefundsRefund", getrefundsrefundEndpoint)
  , ("PostRefundsRefund", postrefundsrefundEndpoint)
  , ("PostRefundsRefundCancel", postrefundsrefundcancelEndpoint)
  ]
