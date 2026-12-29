{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.FileLinks
  ( getfilelinks
  , postfilelinks
  , getfilelinkslink
  , postfilelinkslink
  , fileLinksEndpoints
  , fileLinksEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getfilelinksEndpoint :: StripeEndpoint
getfilelinksEndpoint = StripeEndpoint
  { endpointResource = "file_links"
  , endpointName = "GetFileLinks"
  , endpointMethod = "GET"
  , endpointPath = "/v1/file_links"
  , endpointTable = "stripe_get_file_links"
  }

-- | List all file links
getfilelinks :: AppEnv -> StripeCall -> IO (Either Text Value)
getfilelinks env call = runStripeRequest env getfilelinksEndpoint call

postfilelinksEndpoint :: StripeEndpoint
postfilelinksEndpoint = StripeEndpoint
  { endpointResource = "file_links"
  , endpointName = "PostFileLinks"
  , endpointMethod = "POST"
  , endpointPath = "/v1/file_links"
  , endpointTable = "stripe_post_file_links"
  }

-- | Create a file link
postfilelinks :: AppEnv -> StripeCall -> IO (Either Text Value)
postfilelinks env call = runStripeRequest env postfilelinksEndpoint call

getfilelinkslinkEndpoint :: StripeEndpoint
getfilelinkslinkEndpoint = StripeEndpoint
  { endpointResource = "file_links"
  , endpointName = "GetFileLinksLink"
  , endpointMethod = "GET"
  , endpointPath = "/v1/file_links/{link}"
  , endpointTable = "stripe_get_file_links_link"
  }

-- | Retrieve a file link
getfilelinkslink :: AppEnv -> StripeCall -> IO (Either Text Value)
getfilelinkslink env call = runStripeRequest env getfilelinkslinkEndpoint call

postfilelinkslinkEndpoint :: StripeEndpoint
postfilelinkslinkEndpoint = StripeEndpoint
  { endpointResource = "file_links"
  , endpointName = "PostFileLinksLink"
  , endpointMethod = "POST"
  , endpointPath = "/v1/file_links/{link}"
  , endpointTable = "stripe_post_file_links_link"
  }

-- | Update a file link
postfilelinkslink :: AppEnv -> StripeCall -> IO (Either Text Value)
postfilelinkslink env call = runStripeRequest env postfilelinkslinkEndpoint call

fileLinksEndpoints :: [StripeEndpoint]
fileLinksEndpoints =
  [ getfilelinksEndpoint
  , postfilelinksEndpoint
  , getfilelinkslinkEndpoint
  , postfilelinkslinkEndpoint
  ]

fileLinksEndpointMap :: [(Text, StripeEndpoint)]
fileLinksEndpointMap =
  [ ("GetFileLinks", getfilelinksEndpoint)
  , ("PostFileLinks", postfilelinksEndpoint)
  , ("GetFileLinksLink", getfilelinkslinkEndpoint)
  , ("PostFileLinksLink", postfilelinkslinkEndpoint)
  ]
