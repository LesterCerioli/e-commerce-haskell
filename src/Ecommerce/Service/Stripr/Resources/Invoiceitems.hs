{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Invoiceitems
  ( getinvoiceitems
  , postinvoiceitems
  , deleteinvoiceitemsinvoiceitem
  , getinvoiceitemsinvoiceitem
  , postinvoiceitemsinvoiceitem
  , invoiceitemsEndpoints
  , invoiceitemsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getinvoiceitemsEndpoint :: StripeEndpoint
getinvoiceitemsEndpoint = StripeEndpoint
  { endpointResource = "invoiceitems"
  , endpointName = "GetInvoiceitems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoiceitems"
  , endpointTable = "stripe_get_invoiceitems"
  }

-- | List all invoice items
getinvoiceitems :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoiceitems env call = runStripeRequest env getinvoiceitemsEndpoint call

postinvoiceitemsEndpoint :: StripeEndpoint
postinvoiceitemsEndpoint = StripeEndpoint
  { endpointResource = "invoiceitems"
  , endpointName = "PostInvoiceitems"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoiceitems"
  , endpointTable = "stripe_post_invoiceitems"
  }

-- | Create an invoice item
postinvoiceitems :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoiceitems env call = runStripeRequest env postinvoiceitemsEndpoint call

deleteinvoiceitemsinvoiceitemEndpoint :: StripeEndpoint
deleteinvoiceitemsinvoiceitemEndpoint = StripeEndpoint
  { endpointResource = "invoiceitems"
  , endpointName = "DeleteInvoiceitemsInvoiceitem"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/invoiceitems/{invoiceitem}"
  , endpointTable = "stripe_delete_invoiceitems_invoiceitem"
  }

-- | Delete an invoice item
deleteinvoiceitemsinvoiceitem :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteinvoiceitemsinvoiceitem env call = runStripeRequest env deleteinvoiceitemsinvoiceitemEndpoint call

getinvoiceitemsinvoiceitemEndpoint :: StripeEndpoint
getinvoiceitemsinvoiceitemEndpoint = StripeEndpoint
  { endpointResource = "invoiceitems"
  , endpointName = "GetInvoiceitemsInvoiceitem"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoiceitems/{invoiceitem}"
  , endpointTable = "stripe_get_invoiceitems_invoiceitem"
  }

-- | Retrieve an invoice item
getinvoiceitemsinvoiceitem :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoiceitemsinvoiceitem env call = runStripeRequest env getinvoiceitemsinvoiceitemEndpoint call

postinvoiceitemsinvoiceitemEndpoint :: StripeEndpoint
postinvoiceitemsinvoiceitemEndpoint = StripeEndpoint
  { endpointResource = "invoiceitems"
  , endpointName = "PostInvoiceitemsInvoiceitem"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoiceitems/{invoiceitem}"
  , endpointTable = "stripe_post_invoiceitems_invoiceitem"
  }

-- | Update an invoice item
postinvoiceitemsinvoiceitem :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoiceitemsinvoiceitem env call = runStripeRequest env postinvoiceitemsinvoiceitemEndpoint call

invoiceitemsEndpoints :: [StripeEndpoint]
invoiceitemsEndpoints =
  [ getinvoiceitemsEndpoint
  , postinvoiceitemsEndpoint
  , deleteinvoiceitemsinvoiceitemEndpoint
  , getinvoiceitemsinvoiceitemEndpoint
  , postinvoiceitemsinvoiceitemEndpoint
  ]

invoiceitemsEndpointMap :: [(Text, StripeEndpoint)]
invoiceitemsEndpointMap =
  [ ("GetInvoiceitems", getinvoiceitemsEndpoint)
  , ("PostInvoiceitems", postinvoiceitemsEndpoint)
  , ("DeleteInvoiceitemsInvoiceitem", deleteinvoiceitemsinvoiceitemEndpoint)
  , ("GetInvoiceitemsInvoiceitem", getinvoiceitemsinvoiceitemEndpoint)
  , ("PostInvoiceitemsInvoiceitem", postinvoiceitemsinvoiceitemEndpoint)
  ]
