{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Disputes
  ( getdisputes
  , getdisputesdispute
  , postdisputesdispute
  , postdisputesdisputeclose
  , disputesEndpoints
  , disputesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getdisputesEndpoint :: StripeEndpoint
getdisputesEndpoint = StripeEndpoint
  { endpointResource = "disputes"
  , endpointName = "GetDisputes"
  , endpointMethod = "GET"
  , endpointPath = "/v1/disputes"
  , endpointTable = "stripe_get_disputes"
  }

-- | List all disputes
getdisputes :: AppEnv -> StripeCall -> IO (Either Text Value)
getdisputes env call = runStripeRequest env getdisputesEndpoint call

getdisputesdisputeEndpoint :: StripeEndpoint
getdisputesdisputeEndpoint = StripeEndpoint
  { endpointResource = "disputes"
  , endpointName = "GetDisputesDispute"
  , endpointMethod = "GET"
  , endpointPath = "/v1/disputes/{dispute}"
  , endpointTable = "stripe_get_disputes_dispute"
  }

-- | Retrieve a dispute
getdisputesdispute :: AppEnv -> StripeCall -> IO (Either Text Value)
getdisputesdispute env call = runStripeRequest env getdisputesdisputeEndpoint call

postdisputesdisputeEndpoint :: StripeEndpoint
postdisputesdisputeEndpoint = StripeEndpoint
  { endpointResource = "disputes"
  , endpointName = "PostDisputesDispute"
  , endpointMethod = "POST"
  , endpointPath = "/v1/disputes/{dispute}"
  , endpointTable = "stripe_post_disputes_dispute"
  }

-- | Update a dispute
postdisputesdispute :: AppEnv -> StripeCall -> IO (Either Text Value)
postdisputesdispute env call = runStripeRequest env postdisputesdisputeEndpoint call

postdisputesdisputecloseEndpoint :: StripeEndpoint
postdisputesdisputecloseEndpoint = StripeEndpoint
  { endpointResource = "disputes"
  , endpointName = "PostDisputesDisputeClose"
  , endpointMethod = "POST"
  , endpointPath = "/v1/disputes/{dispute}/close"
  , endpointTable = "stripe_post_disputes_dispute_close"
  }

-- | Close a dispute
postdisputesdisputeclose :: AppEnv -> StripeCall -> IO (Either Text Value)
postdisputesdisputeclose env call = runStripeRequest env postdisputesdisputecloseEndpoint call

disputesEndpoints :: [StripeEndpoint]
disputesEndpoints =
  [ getdisputesEndpoint
  , getdisputesdisputeEndpoint
  , postdisputesdisputeEndpoint
  , postdisputesdisputecloseEndpoint
  ]

disputesEndpointMap :: [(Text, StripeEndpoint)]
disputesEndpointMap =
  [ ("GetDisputes", getdisputesEndpoint)
  , ("GetDisputesDispute", getdisputesdisputeEndpoint)
  , ("PostDisputesDispute", postdisputesdisputeEndpoint)
  , ("PostDisputesDisputeClose", postdisputesdisputecloseEndpoint)
  ]
