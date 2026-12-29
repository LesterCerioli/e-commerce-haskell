{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Quotes
  ( getquotes
  , postquotes
  , getquotesquote
  , postquotesquote
  , postquotesquoteaccept
  , postquotesquotecancel
  , getquotesquotecomputedupfrontlineitems
  , postquotesquotefinalize
  , getquotesquotelineitems
  , getquotesquotepdf
  , quotesEndpoints
  , quotesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getquotesEndpoint :: StripeEndpoint
getquotesEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "GetQuotes"
  , endpointMethod = "GET"
  , endpointPath = "/v1/quotes"
  , endpointTable = "stripe_get_quotes"
  }

-- | List all quotes
getquotes :: AppEnv -> StripeCall -> IO (Either Text Value)
getquotes env call = runStripeRequest env getquotesEndpoint call

postquotesEndpoint :: StripeEndpoint
postquotesEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "PostQuotes"
  , endpointMethod = "POST"
  , endpointPath = "/v1/quotes"
  , endpointTable = "stripe_post_quotes"
  }

-- | Create a quote
postquotes :: AppEnv -> StripeCall -> IO (Either Text Value)
postquotes env call = runStripeRequest env postquotesEndpoint call

getquotesquoteEndpoint :: StripeEndpoint
getquotesquoteEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "GetQuotesQuote"
  , endpointMethod = "GET"
  , endpointPath = "/v1/quotes/{quote}"
  , endpointTable = "stripe_get_quotes_quote"
  }

-- | Retrieve a quote
getquotesquote :: AppEnv -> StripeCall -> IO (Either Text Value)
getquotesquote env call = runStripeRequest env getquotesquoteEndpoint call

postquotesquoteEndpoint :: StripeEndpoint
postquotesquoteEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "PostQuotesQuote"
  , endpointMethod = "POST"
  , endpointPath = "/v1/quotes/{quote}"
  , endpointTable = "stripe_post_quotes_quote"
  }

-- | Update a quote
postquotesquote :: AppEnv -> StripeCall -> IO (Either Text Value)
postquotesquote env call = runStripeRequest env postquotesquoteEndpoint call

postquotesquoteacceptEndpoint :: StripeEndpoint
postquotesquoteacceptEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "PostQuotesQuoteAccept"
  , endpointMethod = "POST"
  , endpointPath = "/v1/quotes/{quote}/accept"
  , endpointTable = "stripe_post_quotes_quote_accept"
  }

-- | Accept a quote
postquotesquoteaccept :: AppEnv -> StripeCall -> IO (Either Text Value)
postquotesquoteaccept env call = runStripeRequest env postquotesquoteacceptEndpoint call

postquotesquotecancelEndpoint :: StripeEndpoint
postquotesquotecancelEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "PostQuotesQuoteCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/quotes/{quote}/cancel"
  , endpointTable = "stripe_post_quotes_quote_cancel"
  }

-- | Cancel a quote
postquotesquotecancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postquotesquotecancel env call = runStripeRequest env postquotesquotecancelEndpoint call

getquotesquotecomputedupfrontlineitemsEndpoint :: StripeEndpoint
getquotesquotecomputedupfrontlineitemsEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "GetQuotesQuoteComputedUpfrontLineItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/quotes/{quote}/computed_upfront_line_items"
  , endpointTable = "stripe_get_quotes_quote_computed_upfront_line_items"
  }

-- | Retrieve a quote's upfront line items
getquotesquotecomputedupfrontlineitems :: AppEnv -> StripeCall -> IO (Either Text Value)
getquotesquotecomputedupfrontlineitems env call = runStripeRequest env getquotesquotecomputedupfrontlineitemsEndpoint call

postquotesquotefinalizeEndpoint :: StripeEndpoint
postquotesquotefinalizeEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "PostQuotesQuoteFinalize"
  , endpointMethod = "POST"
  , endpointPath = "/v1/quotes/{quote}/finalize"
  , endpointTable = "stripe_post_quotes_quote_finalize"
  }

-- | Finalize a quote
postquotesquotefinalize :: AppEnv -> StripeCall -> IO (Either Text Value)
postquotesquotefinalize env call = runStripeRequest env postquotesquotefinalizeEndpoint call

getquotesquotelineitemsEndpoint :: StripeEndpoint
getquotesquotelineitemsEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "GetQuotesQuoteLineItems"
  , endpointMethod = "GET"
  , endpointPath = "/v1/quotes/{quote}/line_items"
  , endpointTable = "stripe_get_quotes_quote_line_items"
  }

-- | Retrieve a quote's line items
getquotesquotelineitems :: AppEnv -> StripeCall -> IO (Either Text Value)
getquotesquotelineitems env call = runStripeRequest env getquotesquotelineitemsEndpoint call

getquotesquotepdfEndpoint :: StripeEndpoint
getquotesquotepdfEndpoint = StripeEndpoint
  { endpointResource = "quotes"
  , endpointName = "GetQuotesQuotePdf"
  , endpointMethod = "GET"
  , endpointPath = "/v1/quotes/{quote}/pdf"
  , endpointTable = "stripe_get_quotes_quote_pdf"
  }

-- | Download quote PDF
getquotesquotepdf :: AppEnv -> StripeCall -> IO (Either Text Value)
getquotesquotepdf env call = runStripeRequest env getquotesquotepdfEndpoint call

quotesEndpoints :: [StripeEndpoint]
quotesEndpoints =
  [ getquotesEndpoint
  , postquotesEndpoint
  , getquotesquoteEndpoint
  , postquotesquoteEndpoint
  , postquotesquoteacceptEndpoint
  , postquotesquotecancelEndpoint
  , getquotesquotecomputedupfrontlineitemsEndpoint
  , postquotesquotefinalizeEndpoint
  , getquotesquotelineitemsEndpoint
  , getquotesquotepdfEndpoint
  ]

quotesEndpointMap :: [(Text, StripeEndpoint)]
quotesEndpointMap =
  [ ("GetQuotes", getquotesEndpoint)
  , ("PostQuotes", postquotesEndpoint)
  , ("GetQuotesQuote", getquotesquoteEndpoint)
  , ("PostQuotesQuote", postquotesquoteEndpoint)
  , ("PostQuotesQuoteAccept", postquotesquoteacceptEndpoint)
  , ("PostQuotesQuoteCancel", postquotesquotecancelEndpoint)
  , ("GetQuotesQuoteComputedUpfrontLineItems", getquotesquotecomputedupfrontlineitemsEndpoint)
  , ("PostQuotesQuoteFinalize", postquotesquotefinalizeEndpoint)
  , ("GetQuotesQuoteLineItems", getquotesquotelineitemsEndpoint)
  , ("GetQuotesQuotePdf", getquotesquotepdfEndpoint)
  ]
