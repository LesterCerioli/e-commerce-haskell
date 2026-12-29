{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Issuing
  ( getissuingauthorizations
  , getissuingauthorizationsauthorization
  , postissuingauthorizationsauthorization
  , postissuingauthorizationsauthorizationapprove
  , postissuingauthorizationsauthorizationdecline
  , getissuingcardholders
  , postissuingcardholders
  , getissuingcardholderscardholder
  , postissuingcardholderscardholder
  , getissuingcards
  , postissuingcards
  , getissuingcardscard
  , postissuingcardscard
  , getissuingdisputes
  , postissuingdisputes
  , getissuingdisputesdispute
  , postissuingdisputesdispute
  , postissuingdisputesdisputesubmit
  , getissuingpersonalizationdesigns
  , postissuingpersonalizationdesigns
  , getissuingpersonalizationdesignspersonalizationdesign
  , postissuingpersonalizationdesignspersonalizationdesign
  , getissuingphysicalbundles
  , getissuingphysicalbundlesphysicalbundle
  , getissuingsettlementssettlement
  , postissuingsettlementssettlement
  , getissuingtokens
  , getissuingtokenstoken
  , postissuingtokenstoken
  , getissuingtransactions
  , getissuingtransactionstransaction
  , postissuingtransactionstransaction
  , issuingEndpoints
  , issuingEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getissuingauthorizationsEndpoint :: StripeEndpoint
getissuingauthorizationsEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingAuthorizations"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/authorizations"
  , endpointTable = "stripe_get_issuing_authorizations"
  }

-- | List all authorizations
getissuingauthorizations :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingauthorizations env call = runStripeRequest env getissuingauthorizationsEndpoint call

getissuingauthorizationsauthorizationEndpoint :: StripeEndpoint
getissuingauthorizationsauthorizationEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingAuthorizationsAuthorization"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/authorizations/{authorization}"
  , endpointTable = "stripe_get_issuing_authorizations_authorization"
  }

-- | Retrieve an authorization
getissuingauthorizationsauthorization :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingauthorizationsauthorization env call = runStripeRequest env getissuingauthorizationsauthorizationEndpoint call

postissuingauthorizationsauthorizationEndpoint :: StripeEndpoint
postissuingauthorizationsauthorizationEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingAuthorizationsAuthorization"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/authorizations/{authorization}"
  , endpointTable = "stripe_post_issuing_authorizations_authorization"
  }

-- | Update an authorization
postissuingauthorizationsauthorization :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingauthorizationsauthorization env call = runStripeRequest env postissuingauthorizationsauthorizationEndpoint call

postissuingauthorizationsauthorizationapproveEndpoint :: StripeEndpoint
postissuingauthorizationsauthorizationapproveEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingAuthorizationsAuthorizationApprove"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/authorizations/{authorization}/approve"
  , endpointTable = "stripe_post_issuing_authorizations_authorization_approve"
  }

-- | Approve an authorization
postissuingauthorizationsauthorizationapprove :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingauthorizationsauthorizationapprove env call = runStripeRequest env postissuingauthorizationsauthorizationapproveEndpoint call

postissuingauthorizationsauthorizationdeclineEndpoint :: StripeEndpoint
postissuingauthorizationsauthorizationdeclineEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingAuthorizationsAuthorizationDecline"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/authorizations/{authorization}/decline"
  , endpointTable = "stripe_post_issuing_authorizations_authorization_decline"
  }

-- | Decline an authorization
postissuingauthorizationsauthorizationdecline :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingauthorizationsauthorizationdecline env call = runStripeRequest env postissuingauthorizationsauthorizationdeclineEndpoint call

getissuingcardholdersEndpoint :: StripeEndpoint
getissuingcardholdersEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingCardholders"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/cardholders"
  , endpointTable = "stripe_get_issuing_cardholders"
  }

-- | List all cardholders
getissuingcardholders :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingcardholders env call = runStripeRequest env getissuingcardholdersEndpoint call

postissuingcardholdersEndpoint :: StripeEndpoint
postissuingcardholdersEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingCardholders"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/cardholders"
  , endpointTable = "stripe_post_issuing_cardholders"
  }

-- | Create a cardholder
postissuingcardholders :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingcardholders env call = runStripeRequest env postissuingcardholdersEndpoint call

getissuingcardholderscardholderEndpoint :: StripeEndpoint
getissuingcardholderscardholderEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingCardholdersCardholder"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/cardholders/{cardholder}"
  , endpointTable = "stripe_get_issuing_cardholders_cardholder"
  }

-- | Retrieve a cardholder
getissuingcardholderscardholder :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingcardholderscardholder env call = runStripeRequest env getissuingcardholderscardholderEndpoint call

postissuingcardholderscardholderEndpoint :: StripeEndpoint
postissuingcardholderscardholderEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingCardholdersCardholder"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/cardholders/{cardholder}"
  , endpointTable = "stripe_post_issuing_cardholders_cardholder"
  }

-- | Update a cardholder
postissuingcardholderscardholder :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingcardholderscardholder env call = runStripeRequest env postissuingcardholderscardholderEndpoint call

getissuingcardsEndpoint :: StripeEndpoint
getissuingcardsEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingCards"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/cards"
  , endpointTable = "stripe_get_issuing_cards"
  }

-- | List all cards
getissuingcards :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingcards env call = runStripeRequest env getissuingcardsEndpoint call

postissuingcardsEndpoint :: StripeEndpoint
postissuingcardsEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingCards"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/cards"
  , endpointTable = "stripe_post_issuing_cards"
  }

-- | Create a card
postissuingcards :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingcards env call = runStripeRequest env postissuingcardsEndpoint call

getissuingcardscardEndpoint :: StripeEndpoint
getissuingcardscardEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingCardsCard"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/cards/{card}"
  , endpointTable = "stripe_get_issuing_cards_card"
  }

-- | Retrieve a card
getissuingcardscard :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingcardscard env call = runStripeRequest env getissuingcardscardEndpoint call

postissuingcardscardEndpoint :: StripeEndpoint
postissuingcardscardEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingCardsCard"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/cards/{card}"
  , endpointTable = "stripe_post_issuing_cards_card"
  }

-- | Update a card
postissuingcardscard :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingcardscard env call = runStripeRequest env postissuingcardscardEndpoint call

getissuingdisputesEndpoint :: StripeEndpoint
getissuingdisputesEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingDisputes"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/disputes"
  , endpointTable = "stripe_get_issuing_disputes"
  }

-- | List all disputes
getissuingdisputes :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingdisputes env call = runStripeRequest env getissuingdisputesEndpoint call

postissuingdisputesEndpoint :: StripeEndpoint
postissuingdisputesEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingDisputes"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/disputes"
  , endpointTable = "stripe_post_issuing_disputes"
  }

-- | Create a dispute
postissuingdisputes :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingdisputes env call = runStripeRequest env postissuingdisputesEndpoint call

getissuingdisputesdisputeEndpoint :: StripeEndpoint
getissuingdisputesdisputeEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingDisputesDispute"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/disputes/{dispute}"
  , endpointTable = "stripe_get_issuing_disputes_dispute"
  }

-- | Retrieve a dispute
getissuingdisputesdispute :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingdisputesdispute env call = runStripeRequest env getissuingdisputesdisputeEndpoint call

postissuingdisputesdisputeEndpoint :: StripeEndpoint
postissuingdisputesdisputeEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingDisputesDispute"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/disputes/{dispute}"
  , endpointTable = "stripe_post_issuing_disputes_dispute"
  }

-- | Update a dispute
postissuingdisputesdispute :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingdisputesdispute env call = runStripeRequest env postissuingdisputesdisputeEndpoint call

postissuingdisputesdisputesubmitEndpoint :: StripeEndpoint
postissuingdisputesdisputesubmitEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingDisputesDisputeSubmit"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/disputes/{dispute}/submit"
  , endpointTable = "stripe_post_issuing_disputes_dispute_submit"
  }

-- | Submit a dispute
postissuingdisputesdisputesubmit :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingdisputesdisputesubmit env call = runStripeRequest env postissuingdisputesdisputesubmitEndpoint call

getissuingpersonalizationdesignsEndpoint :: StripeEndpoint
getissuingpersonalizationdesignsEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingPersonalizationDesigns"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/personalization_designs"
  , endpointTable = "stripe_get_issuing_personalization_designs"
  }

-- | List all personalization designs
getissuingpersonalizationdesigns :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingpersonalizationdesigns env call = runStripeRequest env getissuingpersonalizationdesignsEndpoint call

postissuingpersonalizationdesignsEndpoint :: StripeEndpoint
postissuingpersonalizationdesignsEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingPersonalizationDesigns"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/personalization_designs"
  , endpointTable = "stripe_post_issuing_personalization_designs"
  }

-- | Create a personalization design
postissuingpersonalizationdesigns :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingpersonalizationdesigns env call = runStripeRequest env postissuingpersonalizationdesignsEndpoint call

getissuingpersonalizationdesignspersonalizationdesignEndpoint :: StripeEndpoint
getissuingpersonalizationdesignspersonalizationdesignEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingPersonalizationDesignsPersonalizationDesign"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/personalization_designs/{personalization_design}"
  , endpointTable = "stripe_get_issuing_personalization_designs_personalization_design"
  }

-- | Retrieve a personalization design
getissuingpersonalizationdesignspersonalizationdesign :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingpersonalizationdesignspersonalizationdesign env call = runStripeRequest env getissuingpersonalizationdesignspersonalizationdesignEndpoint call

postissuingpersonalizationdesignspersonalizationdesignEndpoint :: StripeEndpoint
postissuingpersonalizationdesignspersonalizationdesignEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingPersonalizationDesignsPersonalizationDesign"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/personalization_designs/{personalization_design}"
  , endpointTable = "stripe_post_issuing_personalization_designs_personalization_design"
  }

-- | Update a personalization design
postissuingpersonalizationdesignspersonalizationdesign :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingpersonalizationdesignspersonalizationdesign env call = runStripeRequest env postissuingpersonalizationdesignspersonalizationdesignEndpoint call

getissuingphysicalbundlesEndpoint :: StripeEndpoint
getissuingphysicalbundlesEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingPhysicalBundles"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/physical_bundles"
  , endpointTable = "stripe_get_issuing_physical_bundles"
  }

-- | List all physical bundles
getissuingphysicalbundles :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingphysicalbundles env call = runStripeRequest env getissuingphysicalbundlesEndpoint call

getissuingphysicalbundlesphysicalbundleEndpoint :: StripeEndpoint
getissuingphysicalbundlesphysicalbundleEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingPhysicalBundlesPhysicalBundle"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/physical_bundles/{physical_bundle}"
  , endpointTable = "stripe_get_issuing_physical_bundles_physical_bundle"
  }

-- | Retrieve a physical bundle
getissuingphysicalbundlesphysicalbundle :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingphysicalbundlesphysicalbundle env call = runStripeRequest env getissuingphysicalbundlesphysicalbundleEndpoint call

getissuingsettlementssettlementEndpoint :: StripeEndpoint
getissuingsettlementssettlementEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingSettlementsSettlement"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/settlements/{settlement}"
  , endpointTable = "stripe_get_issuing_settlements_settlement"
  }

-- | Retrieve a settlement
getissuingsettlementssettlement :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingsettlementssettlement env call = runStripeRequest env getissuingsettlementssettlementEndpoint call

postissuingsettlementssettlementEndpoint :: StripeEndpoint
postissuingsettlementssettlementEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingSettlementsSettlement"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/settlements/{settlement}"
  , endpointTable = "stripe_post_issuing_settlements_settlement"
  }

-- | Update a settlement
postissuingsettlementssettlement :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingsettlementssettlement env call = runStripeRequest env postissuingsettlementssettlementEndpoint call

getissuingtokensEndpoint :: StripeEndpoint
getissuingtokensEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingTokens"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/tokens"
  , endpointTable = "stripe_get_issuing_tokens"
  }

-- | List all issuing tokens for card
getissuingtokens :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingtokens env call = runStripeRequest env getissuingtokensEndpoint call

getissuingtokenstokenEndpoint :: StripeEndpoint
getissuingtokenstokenEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingTokensToken"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/tokens/{token}"
  , endpointTable = "stripe_get_issuing_tokens_token"
  }

-- | Retrieve an issuing token
getissuingtokenstoken :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingtokenstoken env call = runStripeRequest env getissuingtokenstokenEndpoint call

postissuingtokenstokenEndpoint :: StripeEndpoint
postissuingtokenstokenEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingTokensToken"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/tokens/{token}"
  , endpointTable = "stripe_post_issuing_tokens_token"
  }

-- | Update a token status
postissuingtokenstoken :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingtokenstoken env call = runStripeRequest env postissuingtokenstokenEndpoint call

getissuingtransactionsEndpoint :: StripeEndpoint
getissuingtransactionsEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingTransactions"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/transactions"
  , endpointTable = "stripe_get_issuing_transactions"
  }

-- | List all transactions
getissuingtransactions :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingtransactions env call = runStripeRequest env getissuingtransactionsEndpoint call

getissuingtransactionstransactionEndpoint :: StripeEndpoint
getissuingtransactionstransactionEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "GetIssuingTransactionsTransaction"
  , endpointMethod = "GET"
  , endpointPath = "/v1/issuing/transactions/{transaction}"
  , endpointTable = "stripe_get_issuing_transactions_transaction"
  }

-- | Retrieve a transaction
getissuingtransactionstransaction :: AppEnv -> StripeCall -> IO (Either Text Value)
getissuingtransactionstransaction env call = runStripeRequest env getissuingtransactionstransactionEndpoint call

postissuingtransactionstransactionEndpoint :: StripeEndpoint
postissuingtransactionstransactionEndpoint = StripeEndpoint
  { endpointResource = "issuing"
  , endpointName = "PostIssuingTransactionsTransaction"
  , endpointMethod = "POST"
  , endpointPath = "/v1/issuing/transactions/{transaction}"
  , endpointTable = "stripe_post_issuing_transactions_transaction"
  }

-- | Update a transaction
postissuingtransactionstransaction :: AppEnv -> StripeCall -> IO (Either Text Value)
postissuingtransactionstransaction env call = runStripeRequest env postissuingtransactionstransactionEndpoint call

issuingEndpoints :: [StripeEndpoint]
issuingEndpoints =
  [ getissuingauthorizationsEndpoint
  , getissuingauthorizationsauthorizationEndpoint
  , postissuingauthorizationsauthorizationEndpoint
  , postissuingauthorizationsauthorizationapproveEndpoint
  , postissuingauthorizationsauthorizationdeclineEndpoint
  , getissuingcardholdersEndpoint
  , postissuingcardholdersEndpoint
  , getissuingcardholderscardholderEndpoint
  , postissuingcardholderscardholderEndpoint
  , getissuingcardsEndpoint
  , postissuingcardsEndpoint
  , getissuingcardscardEndpoint
  , postissuingcardscardEndpoint
  , getissuingdisputesEndpoint
  , postissuingdisputesEndpoint
  , getissuingdisputesdisputeEndpoint
  , postissuingdisputesdisputeEndpoint
  , postissuingdisputesdisputesubmitEndpoint
  , getissuingpersonalizationdesignsEndpoint
  , postissuingpersonalizationdesignsEndpoint
  , getissuingpersonalizationdesignspersonalizationdesignEndpoint
  , postissuingpersonalizationdesignspersonalizationdesignEndpoint
  , getissuingphysicalbundlesEndpoint
  , getissuingphysicalbundlesphysicalbundleEndpoint
  , getissuingsettlementssettlementEndpoint
  , postissuingsettlementssettlementEndpoint
  , getissuingtokensEndpoint
  , getissuingtokenstokenEndpoint
  , postissuingtokenstokenEndpoint
  , getissuingtransactionsEndpoint
  , getissuingtransactionstransactionEndpoint
  , postissuingtransactionstransactionEndpoint
  ]

issuingEndpointMap :: [(Text, StripeEndpoint)]
issuingEndpointMap =
  [ ("GetIssuingAuthorizations", getissuingauthorizationsEndpoint)
  , ("GetIssuingAuthorizationsAuthorization", getissuingauthorizationsauthorizationEndpoint)
  , ("PostIssuingAuthorizationsAuthorization", postissuingauthorizationsauthorizationEndpoint)
  , ("PostIssuingAuthorizationsAuthorizationApprove", postissuingauthorizationsauthorizationapproveEndpoint)
  , ("PostIssuingAuthorizationsAuthorizationDecline", postissuingauthorizationsauthorizationdeclineEndpoint)
  , ("GetIssuingCardholders", getissuingcardholdersEndpoint)
  , ("PostIssuingCardholders", postissuingcardholdersEndpoint)
  , ("GetIssuingCardholdersCardholder", getissuingcardholderscardholderEndpoint)
  , ("PostIssuingCardholdersCardholder", postissuingcardholderscardholderEndpoint)
  , ("GetIssuingCards", getissuingcardsEndpoint)
  , ("PostIssuingCards", postissuingcardsEndpoint)
  , ("GetIssuingCardsCard", getissuingcardscardEndpoint)
  , ("PostIssuingCardsCard", postissuingcardscardEndpoint)
  , ("GetIssuingDisputes", getissuingdisputesEndpoint)
  , ("PostIssuingDisputes", postissuingdisputesEndpoint)
  , ("GetIssuingDisputesDispute", getissuingdisputesdisputeEndpoint)
  , ("PostIssuingDisputesDispute", postissuingdisputesdisputeEndpoint)
  , ("PostIssuingDisputesDisputeSubmit", postissuingdisputesdisputesubmitEndpoint)
  , ("GetIssuingPersonalizationDesigns", getissuingpersonalizationdesignsEndpoint)
  , ("PostIssuingPersonalizationDesigns", postissuingpersonalizationdesignsEndpoint)
  , ("GetIssuingPersonalizationDesignsPersonalizationDesign", getissuingpersonalizationdesignspersonalizationdesignEndpoint)
  , ("PostIssuingPersonalizationDesignsPersonalizationDesign", postissuingpersonalizationdesignspersonalizationdesignEndpoint)
  , ("GetIssuingPhysicalBundles", getissuingphysicalbundlesEndpoint)
  , ("GetIssuingPhysicalBundlesPhysicalBundle", getissuingphysicalbundlesphysicalbundleEndpoint)
  , ("GetIssuingSettlementsSettlement", getissuingsettlementssettlementEndpoint)
  , ("PostIssuingSettlementsSettlement", postissuingsettlementssettlementEndpoint)
  , ("GetIssuingTokens", getissuingtokensEndpoint)
  , ("GetIssuingTokensToken", getissuingtokenstokenEndpoint)
  , ("PostIssuingTokensToken", postissuingtokenstokenEndpoint)
  , ("GetIssuingTransactions", getissuingtransactionsEndpoint)
  , ("GetIssuingTransactionsTransaction", getissuingtransactionstransactionEndpoint)
  , ("PostIssuingTransactionsTransaction", postissuingtransactionstransactionEndpoint)
  ]
