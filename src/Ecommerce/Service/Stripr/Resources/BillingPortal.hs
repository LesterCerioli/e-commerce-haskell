{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.BillingPortal
  ( getbillingportalconfigurations
  , postbillingportalconfigurations
  , getbillingportalconfigurationsconfiguration
  , postbillingportalconfigurationsconfiguration
  , postbillingportalsessions
  , billingPortalEndpoints
  , billingPortalEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getbillingportalconfigurationsEndpoint :: StripeEndpoint
getbillingportalconfigurationsEndpoint = StripeEndpoint
  { endpointResource = "billing_portal"
  , endpointName = "GetBillingPortalConfigurations"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing_portal/configurations"
  , endpointTable = "stripe_get_billing_portal_configurations"
  }

-- | List portal configurations
getbillingportalconfigurations :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingportalconfigurations env call = runStripeRequest env getbillingportalconfigurationsEndpoint call

postbillingportalconfigurationsEndpoint :: StripeEndpoint
postbillingportalconfigurationsEndpoint = StripeEndpoint
  { endpointResource = "billing_portal"
  , endpointName = "PostBillingPortalConfigurations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing_portal/configurations"
  , endpointTable = "stripe_post_billing_portal_configurations"
  }

-- | Create a portal configuration
postbillingportalconfigurations :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingportalconfigurations env call = runStripeRequest env postbillingportalconfigurationsEndpoint call

getbillingportalconfigurationsconfigurationEndpoint :: StripeEndpoint
getbillingportalconfigurationsconfigurationEndpoint = StripeEndpoint
  { endpointResource = "billing_portal"
  , endpointName = "GetBillingPortalConfigurationsConfiguration"
  , endpointMethod = "GET"
  , endpointPath = "/v1/billing_portal/configurations/{configuration}"
  , endpointTable = "stripe_get_billing_portal_configurations_configuration"
  }

-- | Retrieve a portal configuration
getbillingportalconfigurationsconfiguration :: AppEnv -> StripeCall -> IO (Either Text Value)
getbillingportalconfigurationsconfiguration env call = runStripeRequest env getbillingportalconfigurationsconfigurationEndpoint call

postbillingportalconfigurationsconfigurationEndpoint :: StripeEndpoint
postbillingportalconfigurationsconfigurationEndpoint = StripeEndpoint
  { endpointResource = "billing_portal"
  , endpointName = "PostBillingPortalConfigurationsConfiguration"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing_portal/configurations/{configuration}"
  , endpointTable = "stripe_post_billing_portal_configurations_configuration"
  }

-- | Update a portal configuration
postbillingportalconfigurationsconfiguration :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingportalconfigurationsconfiguration env call = runStripeRequest env postbillingportalconfigurationsconfigurationEndpoint call

postbillingportalsessionsEndpoint :: StripeEndpoint
postbillingportalsessionsEndpoint = StripeEndpoint
  { endpointResource = "billing_portal"
  , endpointName = "PostBillingPortalSessions"
  , endpointMethod = "POST"
  , endpointPath = "/v1/billing_portal/sessions"
  , endpointTable = "stripe_post_billing_portal_sessions"
  }

-- | Create a portal session
postbillingportalsessions :: AppEnv -> StripeCall -> IO (Either Text Value)
postbillingportalsessions env call = runStripeRequest env postbillingportalsessionsEndpoint call

billingPortalEndpoints :: [StripeEndpoint]
billingPortalEndpoints =
  [ getbillingportalconfigurationsEndpoint
  , postbillingportalconfigurationsEndpoint
  , getbillingportalconfigurationsconfigurationEndpoint
  , postbillingportalconfigurationsconfigurationEndpoint
  , postbillingportalsessionsEndpoint
  ]

billingPortalEndpointMap :: [(Text, StripeEndpoint)]
billingPortalEndpointMap =
  [ ("GetBillingPortalConfigurations", getbillingportalconfigurationsEndpoint)
  , ("PostBillingPortalConfigurations", postbillingportalconfigurationsEndpoint)
  , ("GetBillingPortalConfigurationsConfiguration", getbillingportalconfigurationsconfigurationEndpoint)
  , ("PostBillingPortalConfigurationsConfiguration", postbillingportalconfigurationsconfigurationEndpoint)
  , ("PostBillingPortalSessions", postbillingportalsessionsEndpoint)
  ]
