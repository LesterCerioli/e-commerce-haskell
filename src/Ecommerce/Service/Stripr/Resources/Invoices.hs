{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Invoices
  ( getinvoices
  , postinvoices
  , postinvoicescreatepreview
  , getinvoicessearch
  , deleteinvoicesinvoice
  , getinvoicesinvoice
  , postinvoicesinvoice
  , postinvoicesinvoiceaddlines
  , postinvoicesinvoiceattachpayment
  , postinvoicesinvoicefinalize
  , getinvoicesinvoicelines
  , postinvoicesinvoicelineslineitemid
  , postinvoicesinvoicemarkuncollectible
  , postinvoicesinvoicepay
  , postinvoicesinvoiceremovelines
  , postinvoicesinvoicesend
  , postinvoicesinvoiceupdatelines
  , postinvoicesinvoicevoid
  , invoicesEndpoints
  , invoicesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getinvoicesEndpoint :: StripeEndpoint
getinvoicesEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "GetInvoices"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoices"
  , endpointTable = "stripe_get_invoices"
  }

-- | List all invoices
getinvoices :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoices env call = runStripeRequest env getinvoicesEndpoint call

postinvoicesEndpoint :: StripeEndpoint
postinvoicesEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoices"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices"
  , endpointTable = "stripe_post_invoices"
  }

-- | Create an invoice
postinvoices :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoices env call = runStripeRequest env postinvoicesEndpoint call

postinvoicescreatepreviewEndpoint :: StripeEndpoint
postinvoicescreatepreviewEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesCreatePreview"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/create_preview"
  , endpointTable = "stripe_post_invoices_create_preview"
  }

-- | Create a preview invoice
postinvoicescreatepreview :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicescreatepreview env call = runStripeRequest env postinvoicescreatepreviewEndpoint call

getinvoicessearchEndpoint :: StripeEndpoint
getinvoicessearchEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "GetInvoicesSearch"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoices/search"
  , endpointTable = "stripe_get_invoices_search"
  }

-- | Search invoices
getinvoicessearch :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoicessearch env call = runStripeRequest env getinvoicessearchEndpoint call

deleteinvoicesinvoiceEndpoint :: StripeEndpoint
deleteinvoicesinvoiceEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "DeleteInvoicesInvoice"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/invoices/{invoice}"
  , endpointTable = "stripe_delete_invoices_invoice"
  }

-- | Delete a draft invoice
deleteinvoicesinvoice :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteinvoicesinvoice env call = runStripeRequest env deleteinvoicesinvoiceEndpoint call

getinvoicesinvoiceEndpoint :: StripeEndpoint
getinvoicesinvoiceEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "GetInvoicesInvoice"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoices/{invoice}"
  , endpointTable = "stripe_get_invoices_invoice"
  }

-- | Retrieve an invoice
getinvoicesinvoice :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoicesinvoice env call = runStripeRequest env getinvoicesinvoiceEndpoint call

postinvoicesinvoiceEndpoint :: StripeEndpoint
postinvoicesinvoiceEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoice"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}"
  , endpointTable = "stripe_post_invoices_invoice"
  }

-- | Update an invoice
postinvoicesinvoice :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoice env call = runStripeRequest env postinvoicesinvoiceEndpoint call

postinvoicesinvoiceaddlinesEndpoint :: StripeEndpoint
postinvoicesinvoiceaddlinesEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceAddLines"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/add_lines"
  , endpointTable = "stripe_post_invoices_invoice_add_lines"
  }

-- | Bulk add invoice line items
postinvoicesinvoiceaddlines :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoiceaddlines env call = runStripeRequest env postinvoicesinvoiceaddlinesEndpoint call

postinvoicesinvoiceattachpaymentEndpoint :: StripeEndpoint
postinvoicesinvoiceattachpaymentEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceAttachPayment"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/attach_payment"
  , endpointTable = "stripe_post_invoices_invoice_attach_payment"
  }

-- | Attach a payment to an Invoice
postinvoicesinvoiceattachpayment :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoiceattachpayment env call = runStripeRequest env postinvoicesinvoiceattachpaymentEndpoint call

postinvoicesinvoicefinalizeEndpoint :: StripeEndpoint
postinvoicesinvoicefinalizeEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceFinalize"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/finalize"
  , endpointTable = "stripe_post_invoices_invoice_finalize"
  }

-- | Finalize an invoice
postinvoicesinvoicefinalize :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoicefinalize env call = runStripeRequest env postinvoicesinvoicefinalizeEndpoint call

getinvoicesinvoicelinesEndpoint :: StripeEndpoint
getinvoicesinvoicelinesEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "GetInvoicesInvoiceLines"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoices/{invoice}/lines"
  , endpointTable = "stripe_get_invoices_invoice_lines"
  }

-- | Retrieve an invoice's line items
getinvoicesinvoicelines :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoicesinvoicelines env call = runStripeRequest env getinvoicesinvoicelinesEndpoint call

postinvoicesinvoicelineslineitemidEndpoint :: StripeEndpoint
postinvoicesinvoicelineslineitemidEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceLinesLineItemId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/lines/{line_item_id}"
  , endpointTable = "stripe_post_invoices_invoice_lines_line_item_id"
  }

-- | Update an invoice's line item
postinvoicesinvoicelineslineitemid :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoicelineslineitemid env call = runStripeRequest env postinvoicesinvoicelineslineitemidEndpoint call

postinvoicesinvoicemarkuncollectibleEndpoint :: StripeEndpoint
postinvoicesinvoicemarkuncollectibleEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceMarkUncollectible"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/mark_uncollectible"
  , endpointTable = "stripe_post_invoices_invoice_mark_uncollectible"
  }

-- | Mark an invoice as uncollectible
postinvoicesinvoicemarkuncollectible :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoicemarkuncollectible env call = runStripeRequest env postinvoicesinvoicemarkuncollectibleEndpoint call

postinvoicesinvoicepayEndpoint :: StripeEndpoint
postinvoicesinvoicepayEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoicePay"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/pay"
  , endpointTable = "stripe_post_invoices_invoice_pay"
  }

-- | Pay an invoice
postinvoicesinvoicepay :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoicepay env call = runStripeRequest env postinvoicesinvoicepayEndpoint call

postinvoicesinvoiceremovelinesEndpoint :: StripeEndpoint
postinvoicesinvoiceremovelinesEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceRemoveLines"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/remove_lines"
  , endpointTable = "stripe_post_invoices_invoice_remove_lines"
  }

-- | Bulk remove invoice line items
postinvoicesinvoiceremovelines :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoiceremovelines env call = runStripeRequest env postinvoicesinvoiceremovelinesEndpoint call

postinvoicesinvoicesendEndpoint :: StripeEndpoint
postinvoicesinvoicesendEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceSend"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/send"
  , endpointTable = "stripe_post_invoices_invoice_send"
  }

-- | Send an invoice for manual payment
postinvoicesinvoicesend :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoicesend env call = runStripeRequest env postinvoicesinvoicesendEndpoint call

postinvoicesinvoiceupdatelinesEndpoint :: StripeEndpoint
postinvoicesinvoiceupdatelinesEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceUpdateLines"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/update_lines"
  , endpointTable = "stripe_post_invoices_invoice_update_lines"
  }

-- | Bulk update invoice line items
postinvoicesinvoiceupdatelines :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoiceupdatelines env call = runStripeRequest env postinvoicesinvoiceupdatelinesEndpoint call

postinvoicesinvoicevoidEndpoint :: StripeEndpoint
postinvoicesinvoicevoidEndpoint = StripeEndpoint
  { endpointResource = "invoices"
  , endpointName = "PostInvoicesInvoiceVoid"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoices/{invoice}/void"
  , endpointTable = "stripe_post_invoices_invoice_void"
  }

-- | Void an invoice
postinvoicesinvoicevoid :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicesinvoicevoid env call = runStripeRequest env postinvoicesinvoicevoidEndpoint call

invoicesEndpoints :: [StripeEndpoint]
invoicesEndpoints =
  [ getinvoicesEndpoint
  , postinvoicesEndpoint
  , postinvoicescreatepreviewEndpoint
  , getinvoicessearchEndpoint
  , deleteinvoicesinvoiceEndpoint
  , getinvoicesinvoiceEndpoint
  , postinvoicesinvoiceEndpoint
  , postinvoicesinvoiceaddlinesEndpoint
  , postinvoicesinvoiceattachpaymentEndpoint
  , postinvoicesinvoicefinalizeEndpoint
  , getinvoicesinvoicelinesEndpoint
  , postinvoicesinvoicelineslineitemidEndpoint
  , postinvoicesinvoicemarkuncollectibleEndpoint
  , postinvoicesinvoicepayEndpoint
  , postinvoicesinvoiceremovelinesEndpoint
  , postinvoicesinvoicesendEndpoint
  , postinvoicesinvoiceupdatelinesEndpoint
  , postinvoicesinvoicevoidEndpoint
  ]

invoicesEndpointMap :: [(Text, StripeEndpoint)]
invoicesEndpointMap =
  [ ("GetInvoices", getinvoicesEndpoint)
  , ("PostInvoices", postinvoicesEndpoint)
  , ("PostInvoicesCreatePreview", postinvoicescreatepreviewEndpoint)
  , ("GetInvoicesSearch", getinvoicessearchEndpoint)
  , ("DeleteInvoicesInvoice", deleteinvoicesinvoiceEndpoint)
  , ("GetInvoicesInvoice", getinvoicesinvoiceEndpoint)
  , ("PostInvoicesInvoice", postinvoicesinvoiceEndpoint)
  , ("PostInvoicesInvoiceAddLines", postinvoicesinvoiceaddlinesEndpoint)
  , ("PostInvoicesInvoiceAttachPayment", postinvoicesinvoiceattachpaymentEndpoint)
  , ("PostInvoicesInvoiceFinalize", postinvoicesinvoicefinalizeEndpoint)
  , ("GetInvoicesInvoiceLines", getinvoicesinvoicelinesEndpoint)
  , ("PostInvoicesInvoiceLinesLineItemId", postinvoicesinvoicelineslineitemidEndpoint)
  , ("PostInvoicesInvoiceMarkUncollectible", postinvoicesinvoicemarkuncollectibleEndpoint)
  , ("PostInvoicesInvoicePay", postinvoicesinvoicepayEndpoint)
  , ("PostInvoicesInvoiceRemoveLines", postinvoicesinvoiceremovelinesEndpoint)
  , ("PostInvoicesInvoiceSend", postinvoicesinvoicesendEndpoint)
  , ("PostInvoicesInvoiceUpdateLines", postinvoicesinvoiceupdatelinesEndpoint)
  , ("PostInvoicesInvoiceVoid", postinvoicesinvoicevoidEndpoint)
  ]
