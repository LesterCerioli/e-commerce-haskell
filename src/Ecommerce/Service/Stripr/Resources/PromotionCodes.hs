{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.PromotionCodes
  ( getpromotioncodes
  , postpromotioncodes
  , getpromotioncodespromotioncode
  , postpromotioncodespromotioncode
  , promotionCodesEndpoints
  , promotionCodesEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getpromotioncodesEndpoint :: StripeEndpoint
getpromotioncodesEndpoint = StripeEndpoint
  { endpointResource = "promotion_codes"
  , endpointName = "GetPromotionCodes"
  , endpointMethod = "GET"
  , endpointPath = "/v1/promotion_codes"
  , endpointTable = "stripe_get_promotion_codes"
  }

-- | List all promotion codes
getpromotioncodes :: AppEnv -> StripeCall -> IO (Either Text Value)
getpromotioncodes env call = runStripeRequest env getpromotioncodesEndpoint call

postpromotioncodesEndpoint :: StripeEndpoint
postpromotioncodesEndpoint = StripeEndpoint
  { endpointResource = "promotion_codes"
  , endpointName = "PostPromotionCodes"
  , endpointMethod = "POST"
  , endpointPath = "/v1/promotion_codes"
  , endpointTable = "stripe_post_promotion_codes"
  }

-- | Create a promotion code
postpromotioncodes :: AppEnv -> StripeCall -> IO (Either Text Value)
postpromotioncodes env call = runStripeRequest env postpromotioncodesEndpoint call

getpromotioncodespromotioncodeEndpoint :: StripeEndpoint
getpromotioncodespromotioncodeEndpoint = StripeEndpoint
  { endpointResource = "promotion_codes"
  , endpointName = "GetPromotionCodesPromotionCode"
  , endpointMethod = "GET"
  , endpointPath = "/v1/promotion_codes/{promotion_code}"
  , endpointTable = "stripe_get_promotion_codes_promotion_code"
  }

-- | Retrieve a promotion code
getpromotioncodespromotioncode :: AppEnv -> StripeCall -> IO (Either Text Value)
getpromotioncodespromotioncode env call = runStripeRequest env getpromotioncodespromotioncodeEndpoint call

postpromotioncodespromotioncodeEndpoint :: StripeEndpoint
postpromotioncodespromotioncodeEndpoint = StripeEndpoint
  { endpointResource = "promotion_codes"
  , endpointName = "PostPromotionCodesPromotionCode"
  , endpointMethod = "POST"
  , endpointPath = "/v1/promotion_codes/{promotion_code}"
  , endpointTable = "stripe_post_promotion_codes_promotion_code"
  }

-- | Update a promotion code
postpromotioncodespromotioncode :: AppEnv -> StripeCall -> IO (Either Text Value)
postpromotioncodespromotioncode env call = runStripeRequest env postpromotioncodespromotioncodeEndpoint call

promotionCodesEndpoints :: [StripeEndpoint]
promotionCodesEndpoints =
  [ getpromotioncodesEndpoint
  , postpromotioncodesEndpoint
  , getpromotioncodespromotioncodeEndpoint
  , postpromotioncodespromotioncodeEndpoint
  ]

promotionCodesEndpointMap :: [(Text, StripeEndpoint)]
promotionCodesEndpointMap =
  [ ("GetPromotionCodes", getpromotioncodesEndpoint)
  , ("PostPromotionCodes", postpromotioncodesEndpoint)
  , ("GetPromotionCodesPromotionCode", getpromotioncodespromotioncodeEndpoint)
  , ("PostPromotionCodesPromotionCode", postpromotioncodespromotioncodeEndpoint)
  ]
