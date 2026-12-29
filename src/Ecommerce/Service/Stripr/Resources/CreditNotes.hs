{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.CreditNotes
  ( getcreditnotes
  , postcreditnotes
  , getcreditnotespreview
  , getcreditnotespreviewlines
  , getcreditnotescreditnotelines
  , getcreditnotesid
  , postcreditnotesid
  , postcreditnotesidvoid
  , creditNotesEndpoints
  , creditNotesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getcreditnotesEndpoint :: StripeEndpoint
getcreditnotesEndpoint = StripeEndpoint
  { endpointResource = "credit_notes"
  , endpointName = "GetCreditNotes"
  , endpointMethod = "GET"
  , endpointPath = "/v1/credit_notes"
  , endpointTable = "stripe_get_credit_notes"
  }

-- | List all credit notes
getcreditnotes :: AppEnv -> StripeCall -> IO (Either Text Value)
getcreditnotes env call = runStripeRequest env getcreditnotesEndpoint call

postcreditnotesEndpoint :: StripeEndpoint
postcreditnotesEndpoint = StripeEndpoint
  { endpointResource = "credit_notes"
  , endpointName = "PostCreditNotes"
  , endpointMethod = "POST"
  , endpointPath = "/v1/credit_notes"
  , endpointTable = "stripe_post_credit_notes"
  }

-- | Create a credit note
postcreditnotes :: AppEnv -> StripeCall -> IO (Either Text Value)
postcreditnotes env call = runStripeRequest env postcreditnotesEndpoint call

getcreditnotespreviewEndpoint :: StripeEndpoint
getcreditnotespreviewEndpoint = StripeEndpoint
  { endpointResource = "credit_notes"
  , endpointName = "GetCreditNotesPreview"
  , endpointMethod = "GET"
  , endpointPath = "/v1/credit_notes/preview"
  , endpointTable = "stripe_get_credit_notes_preview"
  }

-- | Preview a credit note
getcreditnotespreview :: AppEnv -> StripeCall -> IO (Either Text Value)
getcreditnotespreview env call = runStripeRequest env getcreditnotespreviewEndpoint call

getcreditnotespreviewlinesEndpoint :: StripeEndpoint
getcreditnotespreviewlinesEndpoint = StripeEndpoint
  { endpointResource = "credit_notes"
  , endpointName = "GetCreditNotesPreviewLines"
  , endpointMethod = "GET"
  , endpointPath = "/v1/credit_notes/preview/lines"
  , endpointTable = "stripe_get_credit_notes_preview_lines"
  }

-- | Retrieve a credit note preview's line items
getcreditnotespreviewlines :: AppEnv -> StripeCall -> IO (Either Text Value)
getcreditnotespreviewlines env call = runStripeRequest env getcreditnotespreviewlinesEndpoint call

getcreditnotescreditnotelinesEndpoint :: StripeEndpoint
getcreditnotescreditnotelinesEndpoint = StripeEndpoint
  { endpointResource = "credit_notes"
  , endpointName = "GetCreditNotesCreditNoteLines"
  , endpointMethod = "GET"
  , endpointPath = "/v1/credit_notes/{credit_note}/lines"
  , endpointTable = "stripe_get_credit_notes_credit_note_lines"
  }

-- | Retrieve a credit note's line items
getcreditnotescreditnotelines :: AppEnv -> StripeCall -> IO (Either Text Value)
getcreditnotescreditnotelines env call = runStripeRequest env getcreditnotescreditnotelinesEndpoint call

getcreditnotesidEndpoint :: StripeEndpoint
getcreditnotesidEndpoint = StripeEndpoint
  { endpointResource = "credit_notes"
  , endpointName = "GetCreditNotesId"
  , endpointMethod = "GET"
  , endpointPath = "/v1/credit_notes/{id}"
  , endpointTable = "stripe_get_credit_notes_id"
  }

-- | Retrieve a credit note
getcreditnotesid :: AppEnv -> StripeCall -> IO (Either Text Value)
getcreditnotesid env call = runStripeRequest env getcreditnotesidEndpoint call

postcreditnotesidEndpoint :: StripeEndpoint
postcreditnotesidEndpoint = StripeEndpoint
  { endpointResource = "credit_notes"
  , endpointName = "PostCreditNotesId"
  , endpointMethod = "POST"
  , endpointPath = "/v1/credit_notes/{id}"
  , endpointTable = "stripe_post_credit_notes_id"
  }

-- | Update a credit note
postcreditnotesid :: AppEnv -> StripeCall -> IO (Either Text Value)
postcreditnotesid env call = runStripeRequest env postcreditnotesidEndpoint call

postcreditnotesidvoidEndpoint :: StripeEndpoint
postcreditnotesidvoidEndpoint = StripeEndpoint
  { endpointResource = "credit_notes"
  , endpointName = "PostCreditNotesIdVoid"
  , endpointMethod = "POST"
  , endpointPath = "/v1/credit_notes/{id}/void"
  , endpointTable = "stripe_post_credit_notes_id_void"
  }

-- | Void a credit note
postcreditnotesidvoid :: AppEnv -> StripeCall -> IO (Either Text Value)
postcreditnotesidvoid env call = runStripeRequest env postcreditnotesidvoidEndpoint call

creditNotesEndpoints :: [StripeEndpoint]
creditNotesEndpoints =
  [ getcreditnotesEndpoint
  , postcreditnotesEndpoint
  , getcreditnotespreviewEndpoint
  , getcreditnotespreviewlinesEndpoint
  , getcreditnotescreditnotelinesEndpoint
  , getcreditnotesidEndpoint
  , postcreditnotesidEndpoint
  , postcreditnotesidvoidEndpoint
  ]

creditNotesEndpointMap :: [(Text, StripeEndpoint)]
creditNotesEndpointMap =
  [ ("GetCreditNotes", getcreditnotesEndpoint)
  , ("PostCreditNotes", postcreditnotesEndpoint)
  , ("GetCreditNotesPreview", getcreditnotespreviewEndpoint)
  , ("GetCreditNotesPreviewLines", getcreditnotespreviewlinesEndpoint)
  , ("GetCreditNotesCreditNoteLines", getcreditnotescreditnotelinesEndpoint)
  , ("GetCreditNotesId", getcreditnotesidEndpoint)
  , ("PostCreditNotesId", postcreditnotesidEndpoint)
  , ("PostCreditNotesIdVoid", postcreditnotesidvoidEndpoint)
  ]
