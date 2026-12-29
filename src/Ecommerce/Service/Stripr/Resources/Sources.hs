{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Sources
  ( postsources
  , getsourcessource
  , postsourcessource
  , getsourcessourcemandatenotificationsmandatenotification
  , getsourcessourcesourcetransactions
  , getsourcessourcesourcetransactionssourcetransaction
  , postsourcessourceverify
  , sourcesEndpoints
  , sourcesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

postsourcesEndpoint :: StripeEndpoint
postsourcesEndpoint = StripeEndpoint
  { endpointResource = "sources"
  , endpointName = "PostSources"
  , endpointMethod = "POST"
  , endpointPath = "/v1/sources"
  , endpointTable = "stripe_post_sources"
  }

-- | Create a source
postsources :: AppEnv -> StripeCall -> IO (Either Text Value)
postsources env call = runStripeRequest env postsourcesEndpoint call

getsourcessourceEndpoint :: StripeEndpoint
getsourcessourceEndpoint = StripeEndpoint
  { endpointResource = "sources"
  , endpointName = "GetSourcesSource"
  , endpointMethod = "GET"
  , endpointPath = "/v1/sources/{source}"
  , endpointTable = "stripe_get_sources_source"
  }

-- | Retrieve a source
getsourcessource :: AppEnv -> StripeCall -> IO (Either Text Value)
getsourcessource env call = runStripeRequest env getsourcessourceEndpoint call

postsourcessourceEndpoint :: StripeEndpoint
postsourcessourceEndpoint = StripeEndpoint
  { endpointResource = "sources"
  , endpointName = "PostSourcesSource"
  , endpointMethod = "POST"
  , endpointPath = "/v1/sources/{source}"
  , endpointTable = "stripe_post_sources_source"
  }

-- | Update a source
postsourcessource :: AppEnv -> StripeCall -> IO (Either Text Value)
postsourcessource env call = runStripeRequest env postsourcessourceEndpoint call

getsourcessourcemandatenotificationsmandatenotificationEndpoint :: StripeEndpoint
getsourcessourcemandatenotificationsmandatenotificationEndpoint = StripeEndpoint
  { endpointResource = "sources"
  , endpointName = "GetSourcesSourceMandateNotificationsMandateNotification"
  , endpointMethod = "GET"
  , endpointPath = "/v1/sources/{source}/mandate_notifications/{mandate_notification}"
  , endpointTable = "stripe_get_sources_source_mandate_notifications_mandate_notificatio"
  }

-- | Retrieve a Source MandateNotification
getsourcessourcemandatenotificationsmandatenotification :: AppEnv -> StripeCall -> IO (Either Text Value)
getsourcessourcemandatenotificationsmandatenotification env call = runStripeRequest env getsourcessourcemandatenotificationsmandatenotificationEndpoint call

getsourcessourcesourcetransactionsEndpoint :: StripeEndpoint
getsourcessourcesourcetransactionsEndpoint = StripeEndpoint
  { endpointResource = "sources"
  , endpointName = "GetSourcesSourceSourceTransactions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/sources/{source}/source_transactions"
  , endpointTable = "stripe_get_sources_source_source_transactions"
  }

getsourcessourcesourcetransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
getsourcessourcesourcetransactions env call = runStripeRequest env getsourcessourcesourcetransactionsEndpoint call

getsourcessourcesourcetransactionssourcetransactionEndpoint :: StripeEndpoint
getsourcessourcesourcetransactionssourcetransactionEndpoint = StripeEndpoint
  { endpointResource = "sources"
  , endpointName = "GetSourcesSourceSourceTransactionsSourceTransaction"
  , endpointMethod = "GET"
  , endpointPath = "/v1/sources/{source}/source_transactions/{source_transaction}"
  , endpointTable = "stripe_get_sources_source_source_transactions_source_transaction"
  }

-- | Retrieve a source transaction
getsourcessourcesourcetransactionssourcetransaction :: AppEnv -> StripeCall -> IO (Either Text Value)
getsourcessourcesourcetransactionssourcetransaction env call = runStripeRequest env getsourcessourcesourcetransactionssourcetransactionEndpoint call

postsourcessourceverifyEndpoint :: StripeEndpoint
postsourcessourceverifyEndpoint = StripeEndpoint
  { endpointResource = "sources"
  , endpointName = "PostSourcesSourceVerify"
  , endpointMethod = "POST"
  , endpointPath = "/v1/sources/{source}/verify"
  , endpointTable = "stripe_post_sources_source_verify"
  }

postsourcessourceverify :: AppEnv -> StripeCall -> IO (Either Text Value)
postsourcessourceverify env call = runStripeRequest env postsourcessourceverifyEndpoint call

sourcesEndpoints :: [StripeEndpoint]
sourcesEndpoints =
  [ postsourcesEndpoint
  , getsourcessourceEndpoint
  , postsourcessourceEndpoint
  , getsourcessourcemandatenotificationsmandatenotificationEndpoint
  , getsourcessourcesourcetransactionsEndpoint
  , getsourcessourcesourcetransactionssourcetransactionEndpoint
  , postsourcessourceverifyEndpoint
  ]

sourcesEndpointMap :: [(Text, StripeEndpoint)]
sourcesEndpointMap =
  [ ("PostSources", postsourcesEndpoint)
  , ("GetSourcesSource", getsourcessourceEndpoint)
  , ("PostSourcesSource", postsourcessourceEndpoint)
  , ("GetSourcesSourceMandateNotificationsMandateNotification", getsourcessourcemandatenotificationsmandatenotificationEndpoint)
  , ("GetSourcesSourceSourceTransactions", getsourcessourcesourcetransactionsEndpoint)
  , ("GetSourcesSourceSourceTransactionsSourceTransaction", getsourcessourcesourcetransactionssourcetransactionEndpoint)
  , ("PostSourcesSourceVerify", postsourcessourceverifyEndpoint)
  ]
