{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Terminal
  ( getterminalconfigurations
  , postterminalconfigurations
  , deleteterminalconfigurationsconfiguration
  , getterminalconfigurationsconfiguration
  , postterminalconfigurationsconfiguration
  , postterminalconnectiontokens
  , getterminallocations
  , postterminallocations
  , deleteterminallocationslocation
  , getterminallocationslocation
  , postterminallocationslocation
  , postterminalonboardinglinks
  , getterminalreaders
  , postterminalreaders
  , deleteterminalreadersreader
  , getterminalreadersreader
  , postterminalreadersreader
  , postterminalreadersreadercancelaction
  , postterminalreadersreadercollectinputs
  , postterminalreadersreadercollectpaymentmethod
  , postterminalreadersreaderconfirmpaymentintent
  , postterminalreadersreaderprocesspaymentintent
  , postterminalreadersreaderprocesssetupintent
  , postterminalreadersreaderrefundpayment
  , postterminalreadersreadersetreaderdisplay
  , postterminalrefunds
  , terminalEndpoints
  , terminalEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getterminalconfigurationsEndpoint :: StripeEndpoint
getterminalconfigurationsEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "GetTerminalConfigurations"
  , endpointMethod = "GET"
  , endpointPath = "/v1/terminal/configurations"
  , endpointTable = "stripe_get_terminal_configurations"
  }

-- | List all Configurations
getterminalconfigurations :: AppEnv -> StripeCall -> IO (Either Text Value)
getterminalconfigurations env call = runStripeRequest env getterminalconfigurationsEndpoint call

postterminalconfigurationsEndpoint :: StripeEndpoint
postterminalconfigurationsEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalConfigurations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/configurations"
  , endpointTable = "stripe_post_terminal_configurations"
  }

-- | Create a Configuration
postterminalconfigurations :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalconfigurations env call = runStripeRequest env postterminalconfigurationsEndpoint call

deleteterminalconfigurationsconfigurationEndpoint :: StripeEndpoint
deleteterminalconfigurationsconfigurationEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "DeleteTerminalConfigurationsConfiguration"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/terminal/configurations/{configuration}"
  , endpointTable = "stripe_delete_terminal_configurations_configuration"
  }

-- | Delete a Configuration
deleteterminalconfigurationsconfiguration :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteterminalconfigurationsconfiguration env call = runStripeRequest env deleteterminalconfigurationsconfigurationEndpoint call

getterminalconfigurationsconfigurationEndpoint :: StripeEndpoint
getterminalconfigurationsconfigurationEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "GetTerminalConfigurationsConfiguration"
  , endpointMethod = "GET"
  , endpointPath = "/v1/terminal/configurations/{configuration}"
  , endpointTable = "stripe_get_terminal_configurations_configuration"
  }

-- | Retrieve a Configuration
getterminalconfigurationsconfiguration :: AppEnv -> StripeCall -> IO (Either Text Value)
getterminalconfigurationsconfiguration env call = runStripeRequest env getterminalconfigurationsconfigurationEndpoint call

postterminalconfigurationsconfigurationEndpoint :: StripeEndpoint
postterminalconfigurationsconfigurationEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalConfigurationsConfiguration"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/configurations/{configuration}"
  , endpointTable = "stripe_post_terminal_configurations_configuration"
  }

-- | Update a Configuration
postterminalconfigurationsconfiguration :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalconfigurationsconfiguration env call = runStripeRequest env postterminalconfigurationsconfigurationEndpoint call

postterminalconnectiontokensEndpoint :: StripeEndpoint
postterminalconnectiontokensEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalConnectionTokens"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/connection_tokens"
  , endpointTable = "stripe_post_terminal_connection_tokens"
  }

-- | Create a Connection Token
postterminalconnectiontokens :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalconnectiontokens env call = runStripeRequest env postterminalconnectiontokensEndpoint call

getterminallocationsEndpoint :: StripeEndpoint
getterminallocationsEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "GetTerminalLocations"
  , endpointMethod = "GET"
  , endpointPath = "/v1/terminal/locations"
  , endpointTable = "stripe_get_terminal_locations"
  }

-- | List all Locations
getterminallocations :: AppEnv -> StripeCall -> IO (Either Text Value)
getterminallocations env call = runStripeRequest env getterminallocationsEndpoint call

postterminallocationsEndpoint :: StripeEndpoint
postterminallocationsEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalLocations"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/locations"
  , endpointTable = "stripe_post_terminal_locations"
  }

-- | Create a Location
postterminallocations :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminallocations env call = runStripeRequest env postterminallocationsEndpoint call

deleteterminallocationslocationEndpoint :: StripeEndpoint
deleteterminallocationslocationEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "DeleteTerminalLocationsLocation"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/terminal/locations/{location}"
  , endpointTable = "stripe_delete_terminal_locations_location"
  }

-- | Delete a Location
deleteterminallocationslocation :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteterminallocationslocation env call = runStripeRequest env deleteterminallocationslocationEndpoint call

getterminallocationslocationEndpoint :: StripeEndpoint
getterminallocationslocationEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "GetTerminalLocationsLocation"
  , endpointMethod = "GET"
  , endpointPath = "/v1/terminal/locations/{location}"
  , endpointTable = "stripe_get_terminal_locations_location"
  }

-- | Retrieve a Location
getterminallocationslocation :: AppEnv -> StripeCall -> IO (Either Text Value)
getterminallocationslocation env call = runStripeRequest env getterminallocationslocationEndpoint call

postterminallocationslocationEndpoint :: StripeEndpoint
postterminallocationslocationEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalLocationsLocation"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/locations/{location}"
  , endpointTable = "stripe_post_terminal_locations_location"
  }

-- | Update a Location
postterminallocationslocation :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminallocationslocation env call = runStripeRequest env postterminallocationslocationEndpoint call

postterminalonboardinglinksEndpoint :: StripeEndpoint
postterminalonboardinglinksEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalOnboardingLinks"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/onboarding_links"
  , endpointTable = "stripe_post_terminal_onboarding_links"
  }

-- | Create an Onboarding Link
postterminalonboardinglinks :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalonboardinglinks env call = runStripeRequest env postterminalonboardinglinksEndpoint call

getterminalreadersEndpoint :: StripeEndpoint
getterminalreadersEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "GetTerminalReaders"
  , endpointMethod = "GET"
  , endpointPath = "/v1/terminal/readers"
  , endpointTable = "stripe_get_terminal_readers"
  }

-- | List all Readers
getterminalreaders :: AppEnv -> StripeCall -> IO (Either Text Value)
getterminalreaders env call = runStripeRequest env getterminalreadersEndpoint call

postterminalreadersEndpoint :: StripeEndpoint
postterminalreadersEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReaders"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers"
  , endpointTable = "stripe_post_terminal_readers"
  }

-- | Create a Reader
postterminalreaders :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreaders env call = runStripeRequest env postterminalreadersEndpoint call

deleteterminalreadersreaderEndpoint :: StripeEndpoint
deleteterminalreadersreaderEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "DeleteTerminalReadersReader"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/terminal/readers/{reader}"
  , endpointTable = "stripe_delete_terminal_readers_reader"
  }

-- | Delete a Reader
deleteterminalreadersreader :: AppEnv -> StripeCall -> IO (Either Text Value)
deleteterminalreadersreader env call = runStripeRequest env deleteterminalreadersreaderEndpoint call

getterminalreadersreaderEndpoint :: StripeEndpoint
getterminalreadersreaderEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "GetTerminalReadersReader"
  , endpointMethod = "GET"
  , endpointPath = "/v1/terminal/readers/{reader}"
  , endpointTable = "stripe_get_terminal_readers_reader"
  }

-- | Retrieve a Reader
getterminalreadersreader :: AppEnv -> StripeCall -> IO (Either Text Value)
getterminalreadersreader env call = runStripeRequest env getterminalreadersreaderEndpoint call

postterminalreadersreaderEndpoint :: StripeEndpoint
postterminalreadersreaderEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReader"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}"
  , endpointTable = "stripe_post_terminal_readers_reader"
  }

-- | Update a Reader
postterminalreadersreader :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreader env call = runStripeRequest env postterminalreadersreaderEndpoint call

postterminalreadersreadercancelactionEndpoint :: StripeEndpoint
postterminalreadersreadercancelactionEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReaderCancelAction"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}/cancel_action"
  , endpointTable = "stripe_post_terminal_readers_reader_cancel_action"
  }

-- | Cancel the current reader action
postterminalreadersreadercancelaction :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreadercancelaction env call = runStripeRequest env postterminalreadersreadercancelactionEndpoint call

postterminalreadersreadercollectinputsEndpoint :: StripeEndpoint
postterminalreadersreadercollectinputsEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReaderCollectInputs"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}/collect_inputs"
  , endpointTable = "stripe_post_terminal_readers_reader_collect_inputs"
  }

-- | Collect inputs using a Reader
postterminalreadersreadercollectinputs :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreadercollectinputs env call = runStripeRequest env postterminalreadersreadercollectinputsEndpoint call

postterminalreadersreadercollectpaymentmethodEndpoint :: StripeEndpoint
postterminalreadersreadercollectpaymentmethodEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReaderCollectPaymentMethod"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}/collect_payment_method"
  , endpointTable = "stripe_post_terminal_readers_reader_collect_payment_method"
  }

-- | Hand off a PaymentIntent to a Reader and collect card details
postterminalreadersreadercollectpaymentmethod :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreadercollectpaymentmethod env call = runStripeRequest env postterminalreadersreadercollectpaymentmethodEndpoint call

postterminalreadersreaderconfirmpaymentintentEndpoint :: StripeEndpoint
postterminalreadersreaderconfirmpaymentintentEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReaderConfirmPaymentIntent"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}/confirm_payment_intent"
  , endpointTable = "stripe_post_terminal_readers_reader_confirm_payment_intent"
  }

-- | Confirm a PaymentIntent on the Reader
postterminalreadersreaderconfirmpaymentintent :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreaderconfirmpaymentintent env call = runStripeRequest env postterminalreadersreaderconfirmpaymentintentEndpoint call

postterminalreadersreaderprocesspaymentintentEndpoint :: StripeEndpoint
postterminalreadersreaderprocesspaymentintentEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReaderProcessPaymentIntent"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}/process_payment_intent"
  , endpointTable = "stripe_post_terminal_readers_reader_process_payment_intent"
  }

-- | Hand-off a PaymentIntent to a Reader
postterminalreadersreaderprocesspaymentintent :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreaderprocesspaymentintent env call = runStripeRequest env postterminalreadersreaderprocesspaymentintentEndpoint call

postterminalreadersreaderprocesssetupintentEndpoint :: StripeEndpoint
postterminalreadersreaderprocesssetupintentEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReaderProcessSetupIntent"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}/process_setup_intent"
  , endpointTable = "stripe_post_terminal_readers_reader_process_setup_intent"
  }

-- | Hand-off a SetupIntent to a Reader
postterminalreadersreaderprocesssetupintent :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreaderprocesssetupintent env call = runStripeRequest env postterminalreadersreaderprocesssetupintentEndpoint call

postterminalreadersreaderrefundpaymentEndpoint :: StripeEndpoint
postterminalreadersreaderrefundpaymentEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReaderRefundPayment"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}/refund_payment"
  , endpointTable = "stripe_post_terminal_readers_reader_refund_payment"
  }

-- | Refund a Charge or a PaymentIntent in-person
postterminalreadersreaderrefundpayment :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreaderrefundpayment env call = runStripeRequest env postterminalreadersreaderrefundpaymentEndpoint call

postterminalreadersreadersetreaderdisplayEndpoint :: StripeEndpoint
postterminalreadersreadersetreaderdisplayEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalReadersReaderSetReaderDisplay"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/readers/{reader}/set_reader_display"
  , endpointTable = "stripe_post_terminal_readers_reader_set_reader_display"
  }

-- | Set reader display
postterminalreadersreadersetreaderdisplay :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalreadersreadersetreaderdisplay env call = runStripeRequest env postterminalreadersreadersetreaderdisplayEndpoint call

postterminalrefundsEndpoint :: StripeEndpoint
postterminalrefundsEndpoint = StripeEndpoint
  { endpointResource = "terminal"
  , endpointName = "PostTerminalRefunds"
  , endpointMethod = "POST"
  , endpointPath = "/v1/terminal/refunds"
  , endpointTable = "stripe_post_terminal_refunds"
  }

-- | Create a refund using a Terminal-supported device.
postterminalrefunds :: AppEnv -> StripeCall -> IO (Either Text Value)
postterminalrefunds env call = runStripeRequest env postterminalrefundsEndpoint call

terminalEndpoints :: [StripeEndpoint]
terminalEndpoints =
  [ getterminalconfigurationsEndpoint
  , postterminalconfigurationsEndpoint
  , deleteterminalconfigurationsconfigurationEndpoint
  , getterminalconfigurationsconfigurationEndpoint
  , postterminalconfigurationsconfigurationEndpoint
  , postterminalconnectiontokensEndpoint
  , getterminallocationsEndpoint
  , postterminallocationsEndpoint
  , deleteterminallocationslocationEndpoint
  , getterminallocationslocationEndpoint
  , postterminallocationslocationEndpoint
  , postterminalonboardinglinksEndpoint
  , getterminalreadersEndpoint
  , postterminalreadersEndpoint
  , deleteterminalreadersreaderEndpoint
  , getterminalreadersreaderEndpoint
  , postterminalreadersreaderEndpoint
  , postterminalreadersreadercancelactionEndpoint
  , postterminalreadersreadercollectinputsEndpoint
  , postterminalreadersreadercollectpaymentmethodEndpoint
  , postterminalreadersreaderconfirmpaymentintentEndpoint
  , postterminalreadersreaderprocesspaymentintentEndpoint
  , postterminalreadersreaderprocesssetupintentEndpoint
  , postterminalreadersreaderrefundpaymentEndpoint
  , postterminalreadersreadersetreaderdisplayEndpoint
  , postterminalrefundsEndpoint
  ]

terminalEndpointMap :: [(Text, StripeEndpoint)]
terminalEndpointMap =
  [ ("GetTerminalConfigurations", getterminalconfigurationsEndpoint)
  , ("PostTerminalConfigurations", postterminalconfigurationsEndpoint)
  , ("DeleteTerminalConfigurationsConfiguration", deleteterminalconfigurationsconfigurationEndpoint)
  , ("GetTerminalConfigurationsConfiguration", getterminalconfigurationsconfigurationEndpoint)
  , ("PostTerminalConfigurationsConfiguration", postterminalconfigurationsconfigurationEndpoint)
  , ("PostTerminalConnectionTokens", postterminalconnectiontokensEndpoint)
  , ("GetTerminalLocations", getterminallocationsEndpoint)
  , ("PostTerminalLocations", postterminallocationsEndpoint)
  , ("DeleteTerminalLocationsLocation", deleteterminallocationslocationEndpoint)
  , ("GetTerminalLocationsLocation", getterminallocationslocationEndpoint)
  , ("PostTerminalLocationsLocation", postterminallocationslocationEndpoint)
  , ("PostTerminalOnboardingLinks", postterminalonboardinglinksEndpoint)
  , ("GetTerminalReaders", getterminalreadersEndpoint)
  , ("PostTerminalReaders", postterminalreadersEndpoint)
  , ("DeleteTerminalReadersReader", deleteterminalreadersreaderEndpoint)
  , ("GetTerminalReadersReader", getterminalreadersreaderEndpoint)
  , ("PostTerminalReadersReader", postterminalreadersreaderEndpoint)
  , ("PostTerminalReadersReaderCancelAction", postterminalreadersreadercancelactionEndpoint)
  , ("PostTerminalReadersReaderCollectInputs", postterminalreadersreadercollectinputsEndpoint)
  , ("PostTerminalReadersReaderCollectPaymentMethod", postterminalreadersreadercollectpaymentmethodEndpoint)
  , ("PostTerminalReadersReaderConfirmPaymentIntent", postterminalreadersreaderconfirmpaymentintentEndpoint)
  , ("PostTerminalReadersReaderProcessPaymentIntent", postterminalreadersreaderprocesspaymentintentEndpoint)
  , ("PostTerminalReadersReaderProcessSetupIntent", postterminalreadersreaderprocesssetupintentEndpoint)
  , ("PostTerminalReadersReaderRefundPayment", postterminalreadersreaderrefundpaymentEndpoint)
  , ("PostTerminalReadersReaderSetReaderDisplay", postterminalreadersreadersetreaderdisplayEndpoint)
  , ("PostTerminalRefunds", postterminalrefundsEndpoint)
  ]
