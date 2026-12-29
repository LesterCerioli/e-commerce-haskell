{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.Coupons
  ( getcoupons
  , postcoupons
  , deletecouponscoupon
  , getcouponscoupon
  , postcouponscoupon
  , couponsEndpoints
  , couponsEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getcouponsEndpoint :: StripeEndpoint
getcouponsEndpoint = StripeEndpoint
  { endpointResource = "coupons"
  , endpointName = "GetCoupons"
  , endpointMethod = "GET"
  , endpointPath = "/v1/coupons"
  , endpointTable = "stripe_get_coupons"
  }

-- | List all coupons
getcoupons :: AppEnv -> StripeCall -> IO (Either Text Value)
getcoupons env call = runStripeRequest env getcouponsEndpoint call

postcouponsEndpoint :: StripeEndpoint
postcouponsEndpoint = StripeEndpoint
  { endpointResource = "coupons"
  , endpointName = "PostCoupons"
  , endpointMethod = "POST"
  , endpointPath = "/v1/coupons"
  , endpointTable = "stripe_post_coupons"
  }

-- | Create a coupon
postcoupons :: AppEnv -> StripeCall -> IO (Either Text Value)
postcoupons env call = runStripeRequest env postcouponsEndpoint call

deletecouponscouponEndpoint :: StripeEndpoint
deletecouponscouponEndpoint = StripeEndpoint
  { endpointResource = "coupons"
  , endpointName = "DeleteCouponsCoupon"
  , endpointMethod = "DELETE"
  , endpointPath = "/v1/coupons/{coupon}"
  , endpointTable = "stripe_delete_coupons_coupon"
  }

-- | Delete a coupon
deletecouponscoupon :: AppEnv -> StripeCall -> IO (Either Text Value)
deletecouponscoupon env call = runStripeRequest env deletecouponscouponEndpoint call

getcouponscouponEndpoint :: StripeEndpoint
getcouponscouponEndpoint = StripeEndpoint
  { endpointResource = "coupons"
  , endpointName = "GetCouponsCoupon"
  , endpointMethod = "GET"
  , endpointPath = "/v1/coupons/{coupon}"
  , endpointTable = "stripe_get_coupons_coupon"
  }

-- | Retrieve a coupon
getcouponscoupon :: AppEnv -> StripeCall -> IO (Either Text Value)
getcouponscoupon env call = runStripeRequest env getcouponscouponEndpoint call

postcouponscouponEndpoint :: StripeEndpoint
postcouponscouponEndpoint = StripeEndpoint
  { endpointResource = "coupons"
  , endpointName = "PostCouponsCoupon"
  , endpointMethod = "POST"
  , endpointPath = "/v1/coupons/{coupon}"
  , endpointTable = "stripe_post_coupons_coupon"
  }

-- | Update a coupon
postcouponscoupon :: AppEnv -> StripeCall -> IO (Either Text Value)
postcouponscoupon env call = runStripeRequest env postcouponscouponEndpoint call

couponsEndpoints :: [StripeEndpoint]
couponsEndpoints =
  [ getcouponsEndpoint
  , postcouponsEndpoint
  , deletecouponscouponEndpoint
  , getcouponscouponEndpoint
  , postcouponscouponEndpoint
  ]

couponsEndpointMap :: [(Text, StripeEndpoint)]
couponsEndpointMap =
  [ ("GetCoupons", getcouponsEndpoint)
  , ("PostCoupons", postcouponsEndpoint)
  , ("DeleteCouponsCoupon", deletecouponscouponEndpoint)
  , ("GetCouponsCoupon", getcouponscouponEndpoint)
  , ("PostCouponsCoupon", postcouponscouponEndpoint)
  ]
