{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Files
  ( getfiles
  , postfiles
  , getfilesfile
  , filesEndpoints
  , filesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getfilesEndpoint :: StripeEndpoint
getfilesEndpoint = StripeEndpoint
  { endpointResource = "files"
  , endpointName = "GetFiles"
  , endpointMethod = "GET"
  , endpointPath = "/v1/files"
  , endpointTable = "stripe_get_files"
  }

-- | List all files
getfiles :: AppEnv -> StripeCall -> IO (Either Text Value)
getfiles env call = runStripeRequest env getfilesEndpoint call

postfilesEndpoint :: StripeEndpoint
postfilesEndpoint = StripeEndpoint
  { endpointResource = "files"
  , endpointName = "PostFiles"
  , endpointMethod = "POST"
  , endpointPath = "/v1/files"
  , endpointTable = "stripe_post_files"
  }

-- | Create a file
postfiles :: AppEnv -> StripeCall -> IO (Either Text Value)
postfiles env call = runStripeRequest env postfilesEndpoint call

getfilesfileEndpoint :: StripeEndpoint
getfilesfileEndpoint = StripeEndpoint
  { endpointResource = "files"
  , endpointName = "GetFilesFile"
  , endpointMethod = "GET"
  , endpointPath = "/v1/files/{file}"
  , endpointTable = "stripe_get_files_file"
  }

-- | Retrieve a file
getfilesfile :: AppEnv -> StripeCall -> IO (Either Text Value)
getfilesfile env call = runStripeRequest env getfilesfileEndpoint call

filesEndpoints :: [StripeEndpoint]
filesEndpoints =
  [ getfilesEndpoint
  , postfilesEndpoint
  , getfilesfileEndpoint
  ]

filesEndpointMap :: [(Text, StripeEndpoint)]
filesEndpointMap =
  [ ("GetFiles", getfilesEndpoint)
  , ("PostFiles", postfilesEndpoint)
  , ("GetFilesFile", getfilesfileEndpoint)
  ]
