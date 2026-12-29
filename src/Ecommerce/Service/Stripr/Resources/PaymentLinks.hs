{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.PaymentLinks
  ( getpaymentlinks
  , postpaymentlinks
  , getpaymentlinkspaymentlink
  , postpaymentlinkspaymentlink
  , getpaymentlinkspaymentlinklineitems
  , paymentLinksEndpoints
  , paymentLinksEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpaymentlinksEndpoint :: StripeEndpoint
getpaymentlinksEndpoint = StripeEndpoint
  { endpointResource = "payment_links"
  , endpointName = "GetPaymentLinks"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_links"
  , endpointTable = "stripe_get_payment_links"
  }

-- | List all payment links
getpaymentlinks :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentlinks env call = runStripeRequest env getpaymentlinksEndpoint call

postpaymentlinksEndpoint :: StripeEndpoint
postpaymentlinksEndpoint = StripeEndpoint
  { endpointResource = "payment_links"
  , endpointName = "PostPaymentLinks"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_links"
  , endpointTable = "stripe_post_payment_links"
  }

-- | Create a payment link
postpaymentlinks :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentlinks env call = runStripeRequest env postpaymentlinksEndpoint call

getpaymentlinkspaymentlinkEndpoint :: StripeEndpoint
getpaymentlinkspaymentlinkEndpoint = StripeEndpoint
  { endpointResource = "payment_links"
  , endpointName = "GetPaymentLinksPaymentLink"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_links/{payment_link}"
  , endpointTable = "stripe_get_payment_links_payment_link"
  }

-- | Retrieve payment link
getpaymentlinkspaymentlink :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentlinkspaymentlink env call = runStripeRequest env getpaymentlinkspaymentlinkEndpoint call

postpaymentlinkspaymentlinkEndpoint :: StripeEndpoint
postpaymentlinkspaymentlinkEndpoint = StripeEndpoint
  { endpointResource = "payment_links"
  , endpointName = "PostPaymentLinksPaymentLink"
  , endpointMethod = "POST"
  , endpointPath = "/v1/payment_links/{payment_link}"
  , endpointTable = "stripe_post_payment_links_payment_link"
  }

-- | Update a payment link
postpaymentlinkspaymentlink :: AppEnv -> StripeCall -> IO (Either Text Value)
postpaymentlinkspaymentlink env call = runStripeRequest env postpaymentlinkspaymentlinkEndpoint call

getpaymentlinkspaymentlinklineitemsEndpoint :: StripeEndpoint
getpaymentlinkspaymentlinklineitemsEndpoint = StripeEndpoint
  { endpointResource = "payment_links"
  , endpointName = "GetPaymentLinksPaymentLinkLineItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/payment_links/{payment_link}/line_items"
  , endpointTable = "stripe_get_payment_links_payment_link_line_items"
  }

-- | Retrieve a payment link's line items
getpaymentlinkspaymentlinklineitems :: AppEnv -> StripeCall -> IO (Either Text Value)
getpaymentlinkspaymentlinklineitems env call = runStripeRequest env getpaymentlinkspaymentlinklineitemsEndpoint call

paymentLinksEndpoints :: [StripeEndpoint]
paymentLinksEndpoints =
  [ getpaymentlinksEndpoint
  , postpaymentlinksEndpoint
  , getpaymentlinkspaymentlinkEndpoint
  , postpaymentlinkspaymentlinkEndpoint
  , getpaymentlinkspaymentlinklineitemsEndpoint
  ]

paymentLinksEndpointMap :: [(Text, StripeEndpoint)]
paymentLinksEndpointMap =
  [ ("GetPaymentLinks", getpaymentlinksEndpoint)
  , ("PostPaymentLinks", postpaymentlinksEndpoint)
  , ("GetPaymentLinksPaymentLink", getpaymentlinkspaymentlinkEndpoint)
  , ("PostPaymentLinksPaymentLink", postpaymentlinkspaymentlinkEndpoint)
  , ("GetPaymentLinksPaymentLinkLineItems", getpaymentlinkspaymentlinklineitemsEndpoint)
  ]
