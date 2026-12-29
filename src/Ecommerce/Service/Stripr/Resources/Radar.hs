{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Radar
  ( getradarearlyfraudwarnings
  , getradarearlyfraudwarningsearlyfraudwarning
  , postradarpaymentevaluations
  , getradarvaluelistitems
  , postradarvaluelistitems
  , deleteradarvaluelistitemsitem
  , getradarvaluelistitemsitem
  , getradarvaluelists
  , postradarvaluelists
  , deleteradarvaluelistsvaluelist
  , getradarvaluelistsvaluelist
  , postradarvaluelistsvaluelist
  , radarEndpoints
  , radarEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getradarearlyfraudwarningsEndpoint :: StripeEndpoint
getradarearlyfraudwarningsEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "GetRadarEarlyFraudWarnings"
  , endpointMethod = "GET"
  , endpointPath = "/v1/radar/early_fraud_warnings"
  , endpointTable = "stripe_get_radar_early_fraud_warnings"
  }

-- | List all early fraud warnings
getradarearlyfraudwarnings :: AppEnv -> StripeCall -> IO (Either Text Value)
getradarearlyfraudwarnings env call = runStripeRequest env getradarearlyfraudwarningsEndpoint call

getradarearlyfraudwarningsearlyfraudwarningEndpoint :: StripeEndpoint
getradarearlyfraudwarningsearlyfraudwarningEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "GetRadarEarlyFraudWarningsEarlyFraudWarning"
  , endpointMethod = "GET"
  , endpointPath = "/v1/radar/early_fraud_warnings/{early_fraud_warning}"
  , endpointTable = "stripe_get_radar_early_fraud_warnings_early_fraud_warning"
  }

-- | Retrieve an early fraud warning
getradarearlyfraudwarningsearlyfraudwarning :: AppEnv -> StripeCall -> IO (Either Text Value)
getradarearlyfraudwarningsearlyfraudwarning env call = runStripeRequest env getradarearlyfraudwarningsearlyfraudwarningEndpoint call

postradarpaymentevaluationsEndpoint :: StripeEndpoint
postradarpaymentevaluationsEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "PostRadarPaymentEvaluations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/radar/payment_evaluations"
  , endpointTable = "stripe_post_radar_payment_evaluations"
  }

-- | Create a Payment Evaluation
postradarpaymentevaluations :: AppEnv -> StripeCall -> IO (Either Text Value)
postradarpaymentevaluations env call = runStripeRequest env postradarpaymentevaluationsEndpoint call

getradarvaluelistitemsEndpoint :: StripeEndpoint
getradarvaluelistitemsEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "GetRadarValueListItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/radar/value_list_items"
  , endpointTable = "stripe_get_radar_value_list_items"
  }

-- | List all value list items
getradarvaluelistitems :: AppEnv -> StripeCall -> IO (Either Text Value)
getradarvaluelistitems env call = runStripeRequest env getradarvaluelistitemsEndpoint call

postradarvaluelistitemsEndpoint :: StripeEndpoint
postradarvaluelistitemsEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "PostRadarValueListItems"
  , endpointMethod = "POST"
  , endpointPath = "/v1/radar/value_list_items"
  , endpointTable = "stripe_post_radar_value_list_items"
  }

-- | Create a value list item
postradarvaluelistitems :: AppEnv -> StripeCall -> IO (Either Text Value)
postradarvaluelistitems env call = runStripeRequest env postradarvaluelistitemsEndpoint call

deleteradarvaluelistitemsitemEndpoint :: StripeEndpoint
deleteradarvaluelistitemsitemEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "DeleteRadarValueListItemsItem"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/radar/value_list_items/{item}"
  , endpointTable = "stripe_delete_radar_value_list_items_item"
  }

-- | Delete a value list item
deleteradarvaluelistitemsitem :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteradarvaluelistitemsitem env call = runStripeRequest env deleteradarvaluelistitemsitemEndpoint call

getradarvaluelistitemsitemEndpoint :: StripeEndpoint
getradarvaluelistitemsitemEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "GetRadarValueListItemsItem"
  , endpointMethod = "GET"
  , endpointPath = "/v1/radar/value_list_items/{item}"
  , endpointTable = "stripe_get_radar_value_list_items_item"
  }

-- | Retrieve a value list item
getradarvaluelistitemsitem :: AppEnv -> StripeCall -> IO (Either Text Value)
getradarvaluelistitemsitem env call = runStripeRequest env getradarvaluelistitemsitemEndpoint call

getradarvaluelistsEndpoint :: StripeEndpoint
getradarvaluelistsEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "GetRadarValueLists"
  , endpointMethod = "GET"
  , endpointPath = "/v1/radar/value_lists"
  , endpointTable = "stripe_get_radar_value_lists"
  }

-- | List all value lists
getradarvaluelists :: AppEnv -> StripeCall -> IO (Either Text Value)
getradarvaluelists env call = runStripeRequest env getradarvaluelistsEndpoint call

postradarvaluelistsEndpoint :: StripeEndpoint
postradarvaluelistsEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "PostRadarValueLists"
  , endpointMethod = "POST"
  , endpointPath = "/v1/radar/value_lists"
  , endpointTable = "stripe_post_radar_value_lists"
  }

-- | Create a value list
postradarvaluelists :: AppEnv -> StripeCall -> IO (Either Text Value)
postradarvaluelists env call = runStripeRequest env postradarvaluelistsEndpoint call

deleteradarvaluelistsvaluelistEndpoint :: StripeEndpoint
deleteradarvaluelistsvaluelistEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "DeleteRadarValueListsValueList"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/radar/value_lists/{value_list}"
  , endpointTable = "stripe_delete_radar_value_lists_value_list"
  }

-- | Delete a value list
deleteradarvaluelistsvaluelist :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteradarvaluelistsvaluelist env call = runStripeRequest env deleteradarvaluelistsvaluelistEndpoint call

getradarvaluelistsvaluelistEndpoint :: StripeEndpoint
getradarvaluelistsvaluelistEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "GetRadarValueListsValueList"
  , endpointMethod = "GET"
  , endpointPath = "/v1/radar/value_lists/{value_list}"
  , endpointTable = "stripe_get_radar_value_lists_value_list"
  }

-- | Retrieve a value list
getradarvaluelistsvaluelist :: AppEnv -> StripeCall -> IO (Either Text Value)
getradarvaluelistsvaluelist env call = runStripeRequest env getradarvaluelistsvaluelistEndpoint call

postradarvaluelistsvaluelistEndpoint :: StripeEndpoint
postradarvaluelistsvaluelistEndpoint = StripeEndpoint
  { endpointResource = "radar"
  , endpointName = "PostRadarValueListsValueList"
  , endpointMethod = "POST"
  , endpointPath = "/v1/radar/value_lists/{value_list}"
  , endpointTable = "stripe_post_radar_value_lists_value_list"
  }

-- | Update a value list
postradarvaluelistsvaluelist :: AppEnv -> StripeCall -> IO (Either Text Value)
postradarvaluelistsvaluelist env call = runStripeRequest env postradarvaluelistsvaluelistEndpoint call

radarEndpoints :: [StripeEndpoint]
radarEndpoints =
  [ getradarearlyfraudwarningsEndpoint
  , getradarearlyfraudwarningsearlyfraudwarningEndpoint
  , postradarpaymentevaluationsEndpoint
  , getradarvaluelistitemsEndpoint
  , postradarvaluelistitemsEndpoint
  , deleteradarvaluelistitemsitemEndpoint
  , getradarvaluelistitemsitemEndpoint
  , getradarvaluelistsEndpoint
  , postradarvaluelistsEndpoint
  , deleteradarvaluelistsvaluelistEndpoint
  , getradarvaluelistsvaluelistEndpoint
  , postradarvaluelistsvaluelistEndpoint
  ]

radarEndpointMap :: [(Text, StripeEndpoint)]
radarEndpointMap =
  [ ("GetRadarEarlyFraudWarnings", getradarearlyfraudwarningsEndpoint)
  , ("GetRadarEarlyFraudWarningsEarlyFraudWarning", getradarearlyfraudwarningsearlyfraudwarningEndpoint)
  , ("PostRadarPaymentEvaluations", postradarpaymentevaluationsEndpoint)
  , ("GetRadarValueListItems", getradarvaluelistitemsEndpoint)
  , ("PostRadarValueListItems", postradarvaluelistitemsEndpoint)
  , ("DeleteRadarValueListItemsItem", deleteradarvaluelistitemsitemEndpoint)
  , ("GetRadarValueListItemsItem", getradarvaluelistitemsitemEndpoint)
  , ("GetRadarValueLists", getradarvaluelistsEndpoint)
  , ("PostRadarValueLists", postradarvaluelistsEndpoint)
  , ("DeleteRadarValueListsValueList", deleteradarvaluelistsvaluelistEndpoint)
  , ("GetRadarValueListsValueList", getradarvaluelistsvaluelistEndpoint)
  , ("PostRadarValueListsValueList", postradarvaluelistsvaluelistEndpoint)
  ]
