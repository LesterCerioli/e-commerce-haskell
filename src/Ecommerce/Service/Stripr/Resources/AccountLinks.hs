{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.AccountLinks
  ( postaccountlinks
  , accountLinksEndpoints
  , accountLinksEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

postaccountlinksEndpoint :: StripeEndpoint
postaccountlinksEndpoint = StripeEndpoint
  { endpointResource = "account_links"
  , endpointName = "PostAccountLinks"
  , endpointMethod = "POST"
  , endpointPath = "/v1/account_links"
  , endpointTable = "stripe_post_account_links"
  }

-- | Create an account link
postaccountlinks :: AppEnv -> StripeCall -> IO (Either Text Value)
postaccountlinks env call = runStripeRequest env postaccountlinksEndpoint call

accountLinksEndpoints :: [StripeEndpoint]
accountLinksEndpoints =
  [ postaccountlinksEndpoint
  ]

accountLinksEndpointMap :: [(Text, StripeEndpoint)]
accountLinksEndpointMap =
  [ ("PostAccountLinks", postaccountlinksEndpoint)
  ]
