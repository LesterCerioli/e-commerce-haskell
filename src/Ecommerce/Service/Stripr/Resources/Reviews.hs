{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Reviews
  ( getreviews
  , getreviewsreview
  , postreviewsreviewapprove
  , reviewsEndpoints
  , reviewsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getreviewsEndpoint :: StripeEndpoint
getreviewsEndpoint = StripeEndpoint
  { endpointResource = "reviews"
  , endpointName = "GetReviews"
  , endpointMethod = "GET"
  , endpointPath = "/v1/reviews"
  , endpointTable = "stripe_get_reviews"
  }

-- | List all open reviews
getreviews :: AppEnv -> StripeCall -> IO (Either Text Value)
getreviews env call = runStripeRequest env getreviewsEndpoint call

getreviewsreviewEndpoint :: StripeEndpoint
getreviewsreviewEndpoint = StripeEndpoint
  { endpointResource = "reviews"
  , endpointName = "GetReviewsReview"
  , endpointMethod = "GET"
  , endpointPath = "/v1/reviews/{review}"
  , endpointTable = "stripe_get_reviews_review"
  }

-- | Retrieve a review
getreviewsreview :: AppEnv -> StripeCall -> IO (Either Text Value)
getreviewsreview env call = runStripeRequest env getreviewsreviewEndpoint call

postreviewsreviewapproveEndpoint :: StripeEndpoint
postreviewsreviewapproveEndpoint = StripeEndpoint
  { endpointResource = "reviews"
  , endpointName = "PostReviewsReviewApprove"
  , endpointMethod = "POST"
  , endpointPath = "/v1/reviews/{review}/approve"
  , endpointTable = "stripe_post_reviews_review_approve"
  }

-- | Approve a review
postreviewsreviewapprove :: AppEnv -> StripeCall -> IO (Either Text Value)
postreviewsreviewapprove env call = runStripeRequest env postreviewsreviewapproveEndpoint call

reviewsEndpoints :: [StripeEndpoint]
reviewsEndpoints =
  [ getreviewsEndpoint
  , getreviewsreviewEndpoint
  , postreviewsreviewapproveEndpoint
  ]

reviewsEndpointMap :: [(Text, StripeEndpoint)]
reviewsEndpointMap =
  [ ("GetReviews", getreviewsEndpoint)
  , ("GetReviewsReview", getreviewsreviewEndpoint)
  , ("PostReviewsReviewApprove", postreviewsreviewapproveEndpoint)
  ]
