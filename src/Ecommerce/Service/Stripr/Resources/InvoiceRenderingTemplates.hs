{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.InvoiceRenderingTemplates
  ( getinvoicerenderingtemplates
  , getinvoicerenderingtemplatestemplate
  , postinvoicerenderingtemplatestemplatearchive
  , postinvoicerenderingtemplatestemplateunarchive
  , invoiceRenderingTemplatesEndpoints
  , invoiceRenderingTemplatesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getinvoicerenderingtemplatesEndpoint :: StripeEndpoint
getinvoicerenderingtemplatesEndpoint = StripeEndpoint
  { endpointResource = "invoice_rendering_templates"
  , endpointName = "GetInvoiceRenderingTemplates"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoice_rendering_templates"
  , endpointTable = "stripe_get_invoice_rendering_templates"
  }

-- | List all invoice rendering templates
getinvoicerenderingtemplates :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoicerenderingtemplates env call = runStripeRequest env getinvoicerenderingtemplatesEndpoint call

getinvoicerenderingtemplatestemplateEndpoint :: StripeEndpoint
getinvoicerenderingtemplatestemplateEndpoint = StripeEndpoint
  { endpointResource = "invoice_rendering_templates"
  , endpointName = "GetInvoiceRenderingTemplatesTemplate"
  , endpointMethod = "GET"
  , endpointPath = "/v1/invoice_rendering_templates/{template}"
  , endpointTable = "stripe_get_invoice_rendering_templates_template"
  }

-- | Retrieve an invoice rendering template
getinvoicerenderingtemplatestemplate :: AppEnv -> StripeCall -> IO (Either Text Value)
getinvoicerenderingtemplatestemplate env call = runStripeRequest env getinvoicerenderingtemplatestemplateEndpoint call

postinvoicerenderingtemplatestemplatearchiveEndpoint :: StripeEndpoint
postinvoicerenderingtemplatestemplatearchiveEndpoint = StripeEndpoint
  { endpointResource = "invoice_rendering_templates"
  , endpointName = "PostInvoiceRenderingTemplatesTemplateArchive"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoice_rendering_templates/{template}/archive"
  , endpointTable = "stripe_post_invoice_rendering_templates_template_archive"
  }

-- | Archive an invoice rendering template
postinvoicerenderingtemplatestemplatearchive :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicerenderingtemplatestemplatearchive env call = runStripeRequest env postinvoicerenderingtemplatestemplatearchiveEndpoint call

postinvoicerenderingtemplatestemplateunarchiveEndpoint :: StripeEndpoint
postinvoicerenderingtemplatestemplateunarchiveEndpoint = StripeEndpoint
  { endpointResource = "invoice_rendering_templates"
  , endpointName = "PostInvoiceRenderingTemplatesTemplateUnarchive"
  , endpointMethod = "POST"
  , endpointPath = "/v1/invoice_rendering_templates/{template}/unarchive"
  , endpointTable = "stripe_post_invoice_rendering_templates_template_unarchive"
  }

-- | Unarchive an invoice rendering template
postinvoicerenderingtemplatestemplateunarchive :: AppEnv -> StripeCall -> IO (Either Text Value)
postinvoicerenderingtemplatestemplateunarchive env call = runStripeRequest env postinvoicerenderingtemplatestemplateunarchiveEndpoint call

invoiceRenderingTemplatesEndpoints :: [StripeEndpoint]
invoiceRenderingTemplatesEndpoints =
  [ getinvoicerenderingtemplatesEndpoint
  , getinvoicerenderingtemplatestemplateEndpoint
  , postinvoicerenderingtemplatestemplatearchiveEndpoint
  , postinvoicerenderingtemplatestemplateunarchiveEndpoint
  ]

invoiceRenderingTemplatesEndpointMap :: [(Text, StripeEndpoint)]
invoiceRenderingTemplatesEndpointMap =
  [ ("GetInvoiceRenderingTemplates", getinvoicerenderingtemplatesEndpoint)
  , ("GetInvoiceRenderingTemplatesTemplate", getinvoicerenderingtemplatestemplateEndpoint)
  , ("PostInvoiceRenderingTemplatesTemplateArchive", postinvoicerenderingtemplatestemplatearchiveEndpoint)
  , ("PostInvoiceRenderingTemplatesTemplateUnarchive", postinvoicerenderingtemplatestemplateunarchiveEndpoint)
  ]
