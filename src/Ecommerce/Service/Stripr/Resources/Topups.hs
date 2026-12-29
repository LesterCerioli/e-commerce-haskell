{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Topups
  ( gettopups
  , posttopups
  , gettopupstopup
  , posttopupstopup
  , posttopupstopupcancel
  , topupsEndpoints
  , topupsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

gettopupsEndpoint :: StripeEndpoint
gettopupsEndpoint = StripeEndpoint
  { endpointResource = "topups"
  , endpointName = "GetTopups"
  , endpointMethod = "GET"
  , endpointPath = "/v1/topups"
  , endpointTable = "stripe_get_topups"
  }

-- | List all top-ups
gettopups :: AppEnv -> StripeCall -> IO (Either Text Value)
gettopups env call = runStripeRequest env gettopupsEndpoint call

posttopupsEndpoint :: StripeEndpoint
posttopupsEndpoint = StripeEndpoint
  { endpointResource = "topups"
  , endpointName = "PostTopups"
  , endpointMethod = "POST"
  , endpointPath = "/v1/topups"
  , endpointTable = "stripe_post_topups"
  }

-- | Create a top-up
posttopups :: AppEnv -> StripeCall -> IO (Either Text Value)
posttopups env call = runStripeRequest env posttopupsEndpoint call

gettopupstopupEndpoint :: StripeEndpoint
gettopupstopupEndpoint = StripeEndpoint
  { endpointResource = "topups"
  , endpointName = "GetTopupsTopup"
  , endpointMethod = "GET"
  , endpointPath = "/v1/topups/{topup}"
  , endpointTable = "stripe_get_topups_topup"
  }

-- | Retrieve a top-up
gettopupstopup :: AppEnv -> StripeCall -> IO (Either Text Value)
gettopupstopup env call = runStripeRequest env gettopupstopupEndpoint call

posttopupstopupEndpoint :: StripeEndpoint
posttopupstopupEndpoint = StripeEndpoint
  { endpointResource = "topups"
  , endpointName = "PostTopupsTopup"
  , endpointMethod = "POST"
  , endpointPath = "/v1/topups/{topup}"
  , endpointTable = "stripe_post_topups_topup"
  }

-- | Update a top-up
posttopupstopup :: AppEnv -> StripeCall -> IO (Either Text Value)
posttopupstopup env call = runStripeRequest env posttopupstopupEndpoint call

posttopupstopupcancelEndpoint :: StripeEndpoint
posttopupstopupcancelEndpoint = StripeEndpoint
  { endpointResource = "topups"
  , endpointName = "PostTopupsTopupCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/topups/{topup}/cancel"
  , endpointTable = "stripe_post_topups_topup_cancel"
  }

-- | Cancel a top-up
posttopupstopupcancel :: AppEnv -> StripeCall -> IO (Either Text Value)
posttopupstopupcancel env call = runStripeRequest env posttopupstopupcancelEndpoint call

topupsEndpoints :: [StripeEndpoint]
topupsEndpoints =
  [ gettopupsEndpoint
  , posttopupsEndpoint
  , gettopupstopupEndpoint
  , posttopupstopupEndpoint
  , posttopupstopupcancelEndpoint
  ]

topupsEndpointMap :: [(Text, StripeEndpoint)]
topupsEndpointMap =
  [ ("GetTopups", gettopupsEndpoint)
  , ("PostTopups", posttopupsEndpoint)
  , ("GetTopupsTopup", gettopupstopupEndpoint)
  , ("PostTopupsTopup", posttopupstopupEndpoint)
  , ("PostTopupsTopupCancel", posttopupstopupcancelEndpoint)
  ]
