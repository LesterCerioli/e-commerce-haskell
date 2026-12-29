{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Apps
  ( getappsinstalls
  , postappsinstalls
  , getappsinstallsid
  , postappsinstallsid
  , postappsinstallsiduninstall
  , getappssecrets
  , postappssecrets
  , postappssecretsdelete
  , getappssecretsfind
  , appsEndpoints
  , appsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getappsinstallsEndpoint :: StripeEndpoint
getappsinstallsEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "GetAppsInstalls"
  , endpointMethod = "GET"
  , endpointPath = "/v1/apps/installs"
  , endpointTable = "stripe_get_apps_installs"
  }

-- | List all app installs
getappsinstalls :: AppEnv -> StripeCall -> IO (Either Text Value)
getappsinstalls env call = runStripeRequest env getappsinstallsEndpoint call

postappsinstallsEndpoint :: StripeEndpoint
postappsinstallsEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "PostAppsInstalls"
  , endpointMethod = "POST"
  , endpointPath = "/v1/apps/installs"
  , endpointTable = "stripe_post_apps_installs"
  }

-- | Create an app install
postappsinstalls :: AppEnv -> StripeCall -> IO (Either Text Value)
postappsinstalls env call = runStripeRequest env postappsinstallsEndpoint call

getappsinstallsidEndpoint :: StripeEndpoint
getappsinstallsidEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "GetAppsInstallsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/apps/installs/{id}"
  , endpointTable = "stripe_get_apps_installs_id"
  }

-- | Retrieve an app install
getappsinstallsid :: AppEnv -> StripeCall -> IO (Either Text Value)
getappsinstallsid env call = runStripeRequest env getappsinstallsidEndpoint call

postappsinstallsidEndpoint :: StripeEndpoint
postappsinstallsidEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "PostAppsInstallsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/apps/installs/{id}"
  , endpointTable = "stripe_post_apps_installs_id"
  }

-- | Update an app install
postappsinstallsid :: AppEnv -> StripeCall -> IO (Either Text Value)
postappsinstallsid env call = runStripeRequest env postappsinstallsidEndpoint call

postappsinstallsiduninstallEndpoint :: StripeEndpoint
postappsinstallsiduninstallEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "PostAppsInstallsIdUninstall"
  , endpointMethod = "POST"
  , endpointPath = "/v1/apps/installs/{id}/uninstall"
  , endpointTable = "stripe_post_apps_installs_id_uninstall"
  }

-- | Uninstall an app install
postappsinstallsiduninstall :: AppEnv -> StripeCall -> IO (Either Text Value)
postappsinstallsiduninstall env call = runStripeRequest env postappsinstallsiduninstallEndpoint call

getappssecretsEndpoint :: StripeEndpoint
getappssecretsEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "GetAppsSecrets"
  , endpointMethod = "GET"
  , endpointPath = "/v1/apps/secrets"
  , endpointTable = "stripe_get_apps_secrets"
  }

-- | List secrets
getappssecrets :: AppEnv -> StripeCall -> IO (Either Text Value)
getappssecrets env call = runStripeRequest env getappssecretsEndpoint call

postappssecretsEndpoint :: StripeEndpoint
postappssecretsEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "PostAppsSecrets"
  , endpointMethod = "POST"
  , endpointPath = "/v1/apps/secrets"
  , endpointTable = "stripe_post_apps_secrets"
  }

-- | Set a Secret
postappssecrets :: AppEnv -> StripeCall -> IO (Either Text Value)
postappssecrets env call = runStripeRequest env postappssecretsEndpoint call

postappssecretsdeleteEndpoint :: StripeEndpoint
postappssecretsdeleteEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "PostAppsSecretsDelete"
  , endpointMethod = "POST"
  , endpointPath = "/v1/apps/secrets/delete"
  , endpointTable = "stripe_post_apps_secrets_delete"
  }

-- | Delete a Secret
postappssecretsdelete :: AppEnv -> StripeCall -> IO (Either Text Value)
postappssecretsdelete env call = runStripeRequest env postappssecretsdeleteEndpoint call

getappssecretsfindEndpoint :: StripeEndpoint
getappssecretsfindEndpoint = StripeEndpoint
  { endpointResource = "apps"
  , endpointName = "GetAppsSecretsFind"
  , endpointMethod = "GET"
  , endpointPath = "/v1/apps/secrets/find"
  , endpointTable = "stripe_get_apps_secrets_find"
  }

-- | Find a Secret
getappssecretsfind :: AppEnv -> StripeCall -> IO (Either Text Value)
getappssecretsfind env call = runStripeRequest env getappssecretsfindEndpoint call

appsEndpoints :: [StripeEndpoint]
appsEndpoints =
  [ getappsinstallsEndpoint
  , postappsinstallsEndpoint
  , getappsinstallsidEndpoint
  , postappsinstallsidEndpoint
  , postappsinstallsiduninstallEndpoint
  , getappssecretsEndpoint
  , postappssecretsEndpoint
  , postappssecretsdeleteEndpoint
  , getappssecretsfindEndpoint
  ]

appsEndpointMap :: [(Text, StripeEndpoint)]
appsEndpointMap =
  [ ("GetAppsInstalls", getappsinstallsEndpoint)
  , ("PostAppsInstalls", postappsinstallsEndpoint)
  , ("GetAppsInstallsId", getappsinstallsidEndpoint)
  , ("PostAppsInstallsId", postappsinstallsidEndpoint)
  , ("PostAppsInstallsIdUninstall", postappsinstallsiduninstallEndpoint)
  , ("GetAppsSecrets", getappssecretsEndpoint)
  , ("PostAppsSecrets", postappssecretsEndpoint)
  , ("PostAppsSecretsDelete", postappssecretsdeleteEndpoint)
  , ("GetAppsSecretsFind", getappssecretsfindEndpoint)
  ]
