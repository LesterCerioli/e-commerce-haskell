{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Tax
  ( gettaxassociationsfind
  , posttaxcalculations
  , gettaxcalculationscalculation
  , gettaxcalculationscalculationlineitems
  , gettaxlocations
  , posttaxlocations
  , gettaxlocationslocation
  , gettaxregistrations
  , posttaxregistrations
  , gettaxregistrationsid
  , posttaxregistrationsid
  , gettaxsettings
  , posttaxsettings
  , posttaxtransactionscreatefromcalculation
  , posttaxtransactionscreatereversal
  , gettaxtransactionstransaction
  , gettaxtransactionstransactionlineitems
  , taxEndpoints
  , taxEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

gettaxassociationsfindEndpoint :: StripeEndpoint
gettaxassociationsfindEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxAssociationsFind"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/associations/find"
  , endpointTable = "stripe_get_tax_associations_find"
  }

-- | Find a Tax Association
gettaxassociationsfind :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxassociationsfind env call = runStripeRequest env gettaxassociationsfindEndpoint call

posttaxcalculationsEndpoint :: StripeEndpoint
posttaxcalculationsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "PostTaxCalculations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax/calculations"
  , endpointTable = "stripe_post_tax_calculations"
  }

-- | Create a Calculation
posttaxcalculations :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxcalculations env call = runStripeRequest env posttaxcalculationsEndpoint call

gettaxcalculationscalculationEndpoint :: StripeEndpoint
gettaxcalculationscalculationEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxCalculationsCalculation"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/calculations/{calculation}"
  , endpointTable = "stripe_get_tax_calculations_calculation"
  }

-- | Retrieve a Calculation
gettaxcalculationscalculation :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxcalculationscalculation env call = runStripeRequest env gettaxcalculationscalculationEndpoint call

gettaxcalculationscalculationlineitemsEndpoint :: StripeEndpoint
gettaxcalculationscalculationlineitemsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxCalculationsCalculationLineItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/calculations/{calculation}/line_items"
  , endpointTable = "stripe_get_tax_calculations_calculation_line_items"
  }

-- | Retrieve a Calculation's line items
gettaxcalculationscalculationlineitems :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxcalculationscalculationlineitems env call = runStripeRequest env gettaxcalculationscalculationlineitemsEndpoint call

gettaxlocationsEndpoint :: StripeEndpoint
gettaxlocationsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxLocations"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/locations"
  , endpointTable = "stripe_get_tax_locations"
  }

-- | List tax locations
gettaxlocations :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxlocations env call = runStripeRequest env gettaxlocationsEndpoint call

posttaxlocationsEndpoint :: StripeEndpoint
posttaxlocationsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "PostTaxLocations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax/locations"
  , endpointTable = "stripe_post_tax_locations"
  }

-- | Create a tax location
posttaxlocations :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxlocations env call = runStripeRequest env posttaxlocationsEndpoint call

gettaxlocationslocationEndpoint :: StripeEndpoint
gettaxlocationslocationEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxLocationsLocation"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/locations/{location}"
  , endpointTable = "stripe_get_tax_locations_location"
  }

-- | Retrieve a tax location
gettaxlocationslocation :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxlocationslocation env call = runStripeRequest env gettaxlocationslocationEndpoint call

gettaxregistrationsEndpoint :: StripeEndpoint
gettaxregistrationsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxRegistrations"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/registrations"
  , endpointTable = "stripe_get_tax_registrations"
  }

-- | List registrations
gettaxregistrations :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxregistrations env call = runStripeRequest env gettaxregistrationsEndpoint call

posttaxregistrationsEndpoint :: StripeEndpoint
posttaxregistrationsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "PostTaxRegistrations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax/registrations"
  , endpointTable = "stripe_post_tax_registrations"
  }

-- | Create a registration
posttaxregistrations :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxregistrations env call = runStripeRequest env posttaxregistrationsEndpoint call

gettaxregistrationsidEndpoint :: StripeEndpoint
gettaxregistrationsidEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxRegistrationsId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/registrations/{id}"
  , endpointTable = "stripe_get_tax_registrations_id"
  }

-- | Retrieve a registration
gettaxregistrationsid :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxregistrationsid env call = runStripeRequest env gettaxregistrationsidEndpoint call

posttaxregistrationsidEndpoint :: StripeEndpoint
posttaxregistrationsidEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "PostTaxRegistrationsId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax/registrations/{id}"
  , endpointTable = "stripe_post_tax_registrations_id"
  }

-- | Update a registration
posttaxregistrationsid :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxregistrationsid env call = runStripeRequest env posttaxregistrationsidEndpoint call

gettaxsettingsEndpoint :: StripeEndpoint
gettaxsettingsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxSettings"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/settings"
  , endpointTable = "stripe_get_tax_settings"
  }

-- | Retrieve settings
gettaxsettings :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxsettings env call = runStripeRequest env gettaxsettingsEndpoint call

posttaxsettingsEndpoint :: StripeEndpoint
posttaxsettingsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "PostTaxSettings"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax/settings"
  , endpointTable = "stripe_post_tax_settings"
  }

-- | Update settings
posttaxsettings :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxsettings env call = runStripeRequest env posttaxsettingsEndpoint call

posttaxtransactionscreatefromcalculationEndpoint :: StripeEndpoint
posttaxtransactionscreatefromcalculationEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "PostTaxTransactionsCreateFromCalculation"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax/transactions/create_from_calculation"
  , endpointTable = "stripe_post_tax_transactions_create_from_calculation"
  }

-- | Create a Transaction from a Calculation
posttaxtransactionscreatefromcalculation :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxtransactionscreatefromcalculation env call = runStripeRequest env posttaxtransactionscreatefromcalculationEndpoint call

posttaxtransactionscreatereversalEndpoint :: StripeEndpoint
posttaxtransactionscreatereversalEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "PostTaxTransactionsCreateReversal"
  , endpointMethod = "POST"
  , endpointPath = "/v1/tax/transactions/create_reversal"
  , endpointTable = "stripe_post_tax_transactions_create_reversal"
  }

-- | Create a reversal Transaction
posttaxtransactionscreatereversal :: AppEnv -> StripeCall -> IO (Either Text Value)
posttaxtransactionscreatereversal env call = runStripeRequest env posttaxtransactionscreatereversalEndpoint call

gettaxtransactionstransactionEndpoint :: StripeEndpoint
gettaxtransactionstransactionEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxTransactionsTransaction"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/transactions/{transaction}"
  , endpointTable = "stripe_get_tax_transactions_transaction"
  }

-- | Retrieve a Transaction
gettaxtransactionstransaction :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxtransactionstransaction env call = runStripeRequest env gettaxtransactionstransactionEndpoint call

gettaxtransactionstransactionlineitemsEndpoint :: StripeEndpoint
gettaxtransactionstransactionlineitemsEndpoint = StripeEndpoint
  { endpointResource = "tax"
  , endpointName = "GetTaxTransactionsTransactionLineItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/tax/transactions/{transaction}/line_items"
  , endpointTable = "stripe_get_tax_transactions_transaction_line_items"
  }

-- | Retrieve a Transaction's line items
gettaxtransactionstransactionlineitems :: AppEnv -> StripeCall -> IO (Either Text Value)
gettaxtransactionstransactionlineitems env call = runStripeRequest env gettaxtransactionstransactionlineitemsEndpoint call

taxEndpoints :: [StripeEndpoint]
taxEndpoints =
  [ gettaxassociationsfindEndpoint
  , posttaxcalculationsEndpoint
  , gettaxcalculationscalculationEndpoint
  , gettaxcalculationscalculationlineitemsEndpoint
  , gettaxlocationsEndpoint
  , posttaxlocationsEndpoint
  , gettaxlocationslocationEndpoint
  , gettaxregistrationsEndpoint
  , posttaxregistrationsEndpoint
  , gettaxregistrationsidEndpoint
  , posttaxregistrationsidEndpoint
  , gettaxsettingsEndpoint
  , posttaxsettingsEndpoint
  , posttaxtransactionscreatefromcalculationEndpoint
  , posttaxtransactionscreatereversalEndpoint
  , gettaxtransactionstransactionEndpoint
  , gettaxtransactionstransactionlineitemsEndpoint
  ]

taxEndpointMap :: [(Text, StripeEndpoint)]
taxEndpointMap =
  [ ("GetTaxAssociationsFind", gettaxassociationsfindEndpoint)
  , ("PostTaxCalculations", posttaxcalculationsEndpoint)
  , ("GetTaxCalculationsCalculation", gettaxcalculationscalculationEndpoint)
  , ("GetTaxCalculationsCalculationLineItems", gettaxcalculationscalculationlineitemsEndpoint)
  , ("GetTaxLocations", gettaxlocationsEndpoint)
  , ("PostTaxLocations", posttaxlocationsEndpoint)
  , ("GetTaxLocationsLocation", gettaxlocationslocationEndpoint)
  , ("GetTaxRegistrations", gettaxregistrationsEndpoint)
  , ("PostTaxRegistrations", posttaxregistrationsEndpoint)
  , ("GetTaxRegistrationsId", gettaxregistrationsidEndpoint)
  , ("PostTaxRegistrationsId", posttaxregistrationsidEndpoint)
  , ("GetTaxSettings", gettaxsettingsEndpoint)
  , ("PostTaxSettings", posttaxsettingsEndpoint)
  , ("PostTaxTransactionsCreateFromCalculation", posttaxtransactionscreatefromcalculationEndpoint)
  , ("PostTaxTransactionsCreateReversal", posttaxtransactionscreatereversalEndpoint)
  , ("GetTaxTransactionsTransaction", gettaxtransactionstransactionEndpoint)
  , ("GetTaxTransactionsTransactionLineItems", gettaxtransactionstransactionlineitemsEndpoint)
  ]
