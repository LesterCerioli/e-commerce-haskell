{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Charges
  ( getcharges
  , postcharges
  , getchargessearch
  , getchargescharge
  , postchargescharge
  , postchargeschargecapture
  , getchargeschargedispute
  , postchargeschargedispute
  , postchargeschargedisputeclose
  , postchargeschargerefund
  , getchargeschargerefunds
  , postchargeschargerefunds
  , getchargeschargerefundsrefund
  , postchargeschargerefundsrefund
  , chargesEndpoints
  , chargesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getchargesEndpoint :: StripeEndpoint
getchargesEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "GetCharges"
  , endpointMethod = "GET"
  , endpointPath = "/v1/charges"
  , endpointTable = "stripe_get_charges"
  }

-- | List all charges
getcharges :: AppEnv -> StripeCall -> IO (Either Text Value)
getcharges env call = runStripeRequest env getchargesEndpoint call

postchargesEndpoint :: StripeEndpoint
postchargesEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "PostCharges"
  , endpointMethod = "POST"
  , endpointPath = "/v1/charges"
  , endpointTable = "stripe_post_charges"
  }

-- | Create a charge
postcharges :: AppEnv -> StripeCall -> IO (Either Text Value)
postcharges env call = runStripeRequest env postchargesEndpoint call

getchargessearchEndpoint :: StripeEndpoint
getchargessearchEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "GetChargesSearch"
  , endpointMethod = "GET"
  , endpointPath = "/v1/charges/search"
  , endpointTable = "stripe_get_charges_search"
  }

-- | Search charges
getchargessearch :: AppEnv -> StripeCall -> IO (Either Text Value)
getchargessearch env call = runStripeRequest env getchargessearchEndpoint call

getchargeschargeEndpoint :: StripeEndpoint
getchargeschargeEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "GetChargesCharge"
  , endpointMethod = "GET"
  , endpointPath = "/v1/charges/{charge}"
  , endpointTable = "stripe_get_charges_charge"
  }

-- | Retrieve a charge
getchargescharge :: AppEnv -> StripeCall -> IO (Either Text Value)
getchargescharge env call = runStripeRequest env getchargeschargeEndpoint call

postchargeschargeEndpoint :: StripeEndpoint
postchargeschargeEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "PostChargesCharge"
  , endpointMethod = "POST"
  , endpointPath = "/v1/charges/{charge}"
  , endpointTable = "stripe_post_charges_charge"
  }

-- | Update a charge
postchargescharge :: AppEnv -> StripeCall -> IO (Either Text Value)
postchargescharge env call = runStripeRequest env postchargeschargeEndpoint call

postchargeschargecaptureEndpoint :: StripeEndpoint
postchargeschargecaptureEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "PostChargesChargeCapture"
  , endpointMethod = "POST"
  , endpointPath = "/v1/charges/{charge}/capture"
  , endpointTable = "stripe_post_charges_charge_capture"
  }

-- | Capture a charge
postchargeschargecapture :: AppEnv -> StripeCall -> IO (Either Text Value)
postchargeschargecapture env call = runStripeRequest env postchargeschargecaptureEndpoint call

getchargeschargedisputeEndpoint :: StripeEndpoint
getchargeschargedisputeEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "GetChargesChargeDispute"
  , endpointMethod = "GET"
  , endpointPath = "/v1/charges/{charge}/dispute"
  , endpointTable = "stripe_get_charges_charge_dispute"
  }

getchargeschargedispute :: AppEnv -> StripeCall -> IO (Either Text Value)
getchargeschargedispute env call = runStripeRequest env getchargeschargedisputeEndpoint call

postchargeschargedisputeEndpoint :: StripeEndpoint
postchargeschargedisputeEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "PostChargesChargeDispute"
  , endpointMethod = "POST"
  , endpointPath = "/v1/charges/{charge}/dispute"
  , endpointTable = "stripe_post_charges_charge_dispute"
  }

postchargeschargedispute :: AppEnv -> StripeCall -> IO (Either Text Value)
postchargeschargedispute env call = runStripeRequest env postchargeschargedisputeEndpoint call

postchargeschargedisputecloseEndpoint :: StripeEndpoint
postchargeschargedisputecloseEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "PostChargesChargeDisputeClose"
  , endpointMethod = "POST"
  , endpointPath = "/v1/charges/{charge}/dispute/close"
  , endpointTable = "stripe_post_charges_charge_dispute_close"
  }

postchargeschargedisputeclose :: AppEnv -> StripeCall -> IO (Either Text Value)
postchargeschargedisputeclose env call = runStripeRequest env postchargeschargedisputecloseEndpoint call

postchargeschargerefundEndpoint :: StripeEndpoint
postchargeschargerefundEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "PostChargesChargeRefund"
  , endpointMethod = "POST"
  , endpointPath = "/v1/charges/{charge}/refund"
  , endpointTable = "stripe_post_charges_charge_refund"
  }

-- | Create a refund
postchargeschargerefund :: AppEnv -> StripeCall -> IO (Either Text Value)
postchargeschargerefund env call = runStripeRequest env postchargeschargerefundEndpoint call

getchargeschargerefundsEndpoint :: StripeEndpoint
getchargeschargerefundsEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "GetChargesChargeRefunds"
  , endpointMethod = "GET"
  , endpointPath = "/v1/charges/{charge}/refunds"
  , endpointTable = "stripe_get_charges_charge_refunds"
  }

-- | List all refunds
getchargeschargerefunds :: AppEnv -> StripeCall -> IO (Either Text Value)
getchargeschargerefunds env call = runStripeRequest env getchargeschargerefundsEndpoint call

postchargeschargerefundsEndpoint :: StripeEndpoint
postchargeschargerefundsEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "PostChargesChargeRefunds"
  , endpointMethod = "POST"
  , endpointPath = "/v1/charges/{charge}/refunds"
  , endpointTable = "stripe_post_charges_charge_refunds"
  }

-- | Create a refund
postchargeschargerefunds :: AppEnv -> StripeCall -> IO (Either Text Value)
postchargeschargerefunds env call = runStripeRequest env postchargeschargerefundsEndpoint call

getchargeschargerefundsrefundEndpoint :: StripeEndpoint
getchargeschargerefundsrefundEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "GetChargesChargeRefundsRefund"
  , endpointMethod = "GET"
  , endpointPath = "/v1/charges/{charge}/refunds/{refund}"
  , endpointTable = "stripe_get_charges_charge_refunds_refund"
  }

getchargeschargerefundsrefund :: AppEnv -> StripeCall -> IO (Either Text Value)
getchargeschargerefundsrefund env call = runStripeRequest env getchargeschargerefundsrefundEndpoint call

postchargeschargerefundsrefundEndpoint :: StripeEndpoint
postchargeschargerefundsrefundEndpoint = StripeEndpoint
  { endpointResource = "charges"
  , endpointName = "PostChargesChargeRefundsRefund"
  , endpointMethod = "POST"
  , endpointPath = "/v1/charges/{charge}/refunds/{refund}"
  , endpointTable = "stripe_post_charges_charge_refunds_refund"
  }

postchargeschargerefundsrefund :: AppEnv -> StripeCall -> IO (Either Text Value)
postchargeschargerefundsrefund env call = runStripeRequest env postchargeschargerefundsrefundEndpoint call

chargesEndpoints :: [StripeEndpoint]
chargesEndpoints =
  [ getchargesEndpoint
  , postchargesEndpoint
  , getchargessearchEndpoint
  , getchargeschargeEndpoint
  , postchargeschargeEndpoint
  , postchargeschargecaptureEndpoint
  , getchargeschargedisputeEndpoint
  , postchargeschargedisputeEndpoint
  , postchargeschargedisputecloseEndpoint
  , postchargeschargerefundEndpoint
  , getchargeschargerefundsEndpoint
  , postchargeschargerefundsEndpoint
  , getchargeschargerefundsrefundEndpoint
  , postchargeschargerefundsrefundEndpoint
  ]

chargesEndpointMap :: [(Text, StripeEndpoint)]
chargesEndpointMap =
  [ ("GetCharges", getchargesEndpoint)
  , ("PostCharges", postchargesEndpoint)
  , ("GetChargesSearch", getchargessearchEndpoint)
  , ("GetChargesCharge", getchargeschargeEndpoint)
  , ("PostChargesCharge", postchargeschargeEndpoint)
  , ("PostChargesChargeCapture", postchargeschargecaptureEndpoint)
  , ("GetChargesChargeDispute", getchargeschargedisputeEndpoint)
  , ("PostChargesChargeDispute", postchargeschargedisputeEndpoint)
  , ("PostChargesChargeDisputeClose", postchargeschargedisputecloseEndpoint)
  , ("PostChargesChargeRefund", postchargeschargerefundEndpoint)
  , ("GetChargesChargeRefunds", getchargeschargerefundsEndpoint)
  , ("PostChargesChargeRefunds", postchargeschargerefundsEndpoint)
  , ("GetChargesChargeRefundsRefund", getchargeschargerefundsrefundEndpoint)
  , ("PostChargesChargeRefundsRefund", postchargeschargerefundsrefundEndpoint)
  ]
