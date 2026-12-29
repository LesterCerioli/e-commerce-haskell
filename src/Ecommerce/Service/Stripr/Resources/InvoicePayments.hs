{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.InvoicePayments
  ( getinvoicepayments
  , getinvoicepaymentsinvoicepayment
  , invoicePaymentsEndpoints
  , invoicePaymentsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getinvoicepaymentsEndpoint :: StripeEndpoint
getinvoicepaymentsEndpoint = StripeEndpoint
  { endpointResource = "invoice_payments"
  , endpointName = "GetInvoicePayments"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoice_payments"
  , endpointTable = "stripe_get_invoice_payments"
  }

-- | List all payments for an invoice
getinvoicepayments :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoicepayments env call = runStripeRequest env getinvoicepaymentsEndpoint call

getinvoicepaymentsinvoicepaymentEndpoint :: StripeEndpoint
getinvoicepaymentsinvoicepaymentEndpoint = StripeEndpoint
  { endpointResource = "invoice_payments"
  , endpointName = "GetInvoicePaymentsInvoicePayment"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoice_payments/{invoice_payment}"
  , endpointTable = "stripe_get_invoice_payments_invoice_payment"
  }

-- | Retrieve an InvoicePayment
getinvoicepaymentsinvoicepayment :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoicepaymentsinvoicepayment env call = runStripeRequest env getinvoicepaymentsinvoicepaymentEndpoint call

invoicePaymentsEndpoints :: [StripeEndpoint]
invoicePaymentsEndpoints =
  [ getinvoicepaymentsEndpoint
  , getinvoicepaymentsinvoicepaymentEndpoint
  ]

invoicePaymentsEndpointMap :: [(Text, StripeEndpoint)]
invoicePaymentsEndpointMap =
  [ ("GetInvoicePayments", getinvoicepaymentsEndpoint)
  , ("GetInvoicePaymentsInvoicePayment", getinvoicepaymentsinvoicepaymentEndpoint)
  ]
