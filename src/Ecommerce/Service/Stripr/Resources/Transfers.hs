{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Transfers
  ( gettransfers
  , posttransfers
  , gettransfersidreversals
  , posttransfersidreversals
  , gettransferstransfer
  , posttransferstransfer
  , gettransferstransferreversalsid
  , posttransferstransferreversalsid
  , transfersEndpoints
  , transfersEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

gettransfersEndpoint :: StripeEndpoint
gettransfersEndpoint = StripeEndpoint
  { endpointResource = "transfers"
  , endpointName = "GetTransfers"
  , endpointMethod = "GET"
  , endpointPath = "/v1/transfers"
  , endpointTable = "stripe_get_transfers"
  }

-- | List all transfers
gettransfers :: AppEnv -> StripeCall -> IO (Either Text Value)
gettransfers env call = runStripeRequest env gettransfersEndpoint call

posttransfersEndpoint :: StripeEndpoint
posttransfersEndpoint = StripeEndpoint
  { endpointResource = "transfers"
  , endpointName = "PostTransfers"
  , endpointMethod = "POST"
  , endpointPath = "/v1/transfers"
  , endpointTable = "stripe_post_transfers"
  }

-- | Create a transfer
posttransfers :: AppEnv -> StripeCall -> IO (Either Text Value)
posttransfers env call = runStripeRequest env posttransfersEndpoint call

gettransfersidreversalsEndpoint :: StripeEndpoint
gettransfersidreversalsEndpoint = StripeEndpoint
  { endpointResource = "transfers"
  , endpointName = "GetTransfersIdReversals"
  , endpointMethod = "GET"
  , endpointPath = "/v1/transfers/{id}/reversals"
  , endpointTable = "stripe_get_transfers_id_reversals"
  }

-- | List all reversals
gettransfersidreversals :: AppEnv -> StripeCall -> IO (Either Text Value)
gettransfersidreversals env call = runStripeRequest env gettransfersidreversalsEndpoint call

posttransfersidreversalsEndpoint :: StripeEndpoint
posttransfersidreversalsEndpoint = StripeEndpoint
  { endpointResource = "transfers"
  , endpointName = "PostTransfersIdReversals"
  , endpointMethod = "POST"
  , endpointPath = "/v1/transfers/{id}/reversals"
  , endpointTable = "stripe_post_transfers_id_reversals"
  }

-- | Create a transfer reversal
posttransfersidreversals :: AppEnv -> StripeCall -> IO (Either Text Value)
posttransfersidreversals env call = runStripeRequest env posttransfersidreversalsEndpoint call

gettransferstransferEndpoint :: StripeEndpoint
gettransferstransferEndpoint = StripeEndpoint
  { endpointResource = "transfers"
  , endpointName = "GetTransfersTransfer"
  , endpointMethod = "GET"
  , endpointPath = "/v1/transfers/{transfer}"
  , endpointTable = "stripe_get_transfers_transfer"
  }

-- | Retrieve a transfer
gettransferstransfer :: AppEnv -> StripeCall -> IO (Either Text Value)
gettransferstransfer env call = runStripeRequest env gettransferstransferEndpoint call

posttransferstransferEndpoint :: StripeEndpoint
posttransferstransferEndpoint = StripeEndpoint
  { endpointResource = "transfers"
  , endpointName = "PostTransfersTransfer"
  , endpointMethod = "POST"
  , endpointPath = "/v1/transfers/{transfer}"
  , endpointTable = "stripe_post_transfers_transfer"
  }

-- | Update a transfer
posttransferstransfer :: AppEnv -> StripeCall -> IO (Either Text Value)
posttransferstransfer env call = runStripeRequest env posttransferstransferEndpoint call

gettransferstransferreversalsidEndpoint :: StripeEndpoint
gettransferstransferreversalsidEndpoint = StripeEndpoint
  { endpointResource = "transfers"
  , endpointName = "GetTransfersTransferReversalsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/transfers/{transfer}/reversals/{id}"
  , endpointTable = "stripe_get_transfers_transfer_reversals_id"
  }

-- | Retrieve a reversal
gettransferstransferreversalsid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettransferstransferreversalsid env call = runStripeRequest env gettransferstransferreversalsidEndpoint call

posttransferstransferreversalsidEndpoint :: StripeEndpoint
posttransferstransferreversalsidEndpoint = StripeEndpoint
  { endpointResource = "transfers"
  , endpointName = "PostTransfersTransferReversalsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/transfers/{transfer}/reversals/{id}"
  , endpointTable = "stripe_post_transfers_transfer_reversals_id"
  }

-- | Update a reversal
posttransferstransferreversalsid :: AppEnv -> StripeCall -> IO (Either Text Value)
posttransferstransferreversalsid env call = runStripeRequest env posttransferstransferreversalsidEndpoint call

transfersEndpoints :: [StripeEndpoint]
transfersEndpoints =
  [ gettransfersEndpoint
  , posttransfersEndpoint
  , gettransfersidreversalsEndpoint
  , posttransfersidreversalsEndpoint
  , gettransferstransferEndpoint
  , posttransferstransferEndpoint
  , gettransferstransferreversalsidEndpoint
  , posttransferstransferreversalsidEndpoint
  ]

transfersEndpointMap :: [(Text, StripeEndpoint)]
transfersEndpointMap =
  [ ("GetTransfers", gettransfersEndpoint)
  , ("PostTransfers", posttransfersEndpoint)
  , ("GetTransfersIdReversals", gettransfersidreversalsEndpoint)
  , ("PostTransfersIdReversals", posttransfersidreversalsEndpoint)
  , ("GetTransfersTransfer", gettransferstransferEndpoint)
  , ("PostTransfersTransfer", posttransferstransferEndpoint)
  , ("GetTransfersTransferReversalsId", gettransferstransferreversalsidEndpoint)
  , ("PostTransfersTransferReversalsId", posttransferstransferreversalsidEndpoint)
  ]
