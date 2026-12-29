{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.Stripr.Resources.ThreeDSecure
  ( getthreedsecureauthentications
  , postthreedsecureauthentications
  , getthreedsecureauthenticationsauthentication
  , postthreedsecureauthenticationsauthenticationcancel
  , postthreedsecureauthenticationsauthenticationsubmit
  , threeDSecureEndpoints
  , threeDSecureEndpointMap
  ) where

import Data.Aeson (Value)
import Data.Text (Text)
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Service.Stripr.Client (runStripeRequest)
import Ecommerce.Service.Stripr.Types (StripeCall(..), StripeEndpoint(..), mkEmptyCall)

getthreedsecureauthenticationsEndpoint :: StripeEndpoint
getthreedsecureauthenticationsEndpoint = StripeEndpoint
  { endpointResource = "three_d_secure"
  , endpointName = "GetThreeDSecureAuthentications"
  , endpointMethod = "GET"
  , endpointPath = "/v1/three_d_secure/authentications"
  , endpointTable = "stripe_get_three_dsecure_authentications"
  }

-- | List all 3D Secure Authentications
getthreedsecureauthentications :: AppEnv -> StripeCall -> IO (Either Text Value)
getthreedsecureauthentications env call = runStripeRequest env getthreedsecureauthenticationsEndpoint call

postthreedsecureauthenticationsEndpoint :: StripeEndpoint
postthreedsecureauthenticationsEndpoint = StripeEndpoint
  { endpointResource = "three_d_secure"
  , endpointName = "PostThreeDSecureAuthentications"
  , endpointMethod = "POST"
  , endpointPath = "/v1/three_d_secure/authentications"
  , endpointTable = "stripe_post_three_dsecure_authentications"
  }

-- | Create a 3DS Authentication
postthreedsecureauthentications :: AppEnv -> StripeCall -> IO (Either Text Value)
postthreedsecureauthentications env call = runStripeRequest env postthreedsecureauthenticationsEndpoint call

getthreedsecureauthenticationsauthenticationEndpoint :: StripeEndpoint
getthreedsecureauthenticationsauthenticationEndpoint = StripeEndpoint
  { endpointResource = "three_d_secure"
  , endpointName = "GetThreeDSecureAuthenticationsAuthentication"
  , endpointMethod = "GET"
  , endpointPath = "/v1/three_d_secure/authentications/{authentication}"
  , endpointTable = "stripe_get_three_dsecure_authentications_authentication"
  }

-- | Retrieve a 3DS Authentication
getthreedsecureauthenticationsauthentication :: AppEnv -> StripeCall -> IO (Either Text Value)
getthreedsecureauthenticationsauthentication env call = runStripeRequest env getthreedsecureauthenticationsauthenticationEndpoint call

postthreedsecureauthenticationsauthenticationcancelEndpoint :: StripeEndpoint
postthreedsecureauthenticationsauthenticationcancelEndpoint = StripeEndpoint
  { endpointResource = "three_d_secure"
  , endpointName = "PostThreeDSecureAuthenticationsAuthenticationCancel"
  , endpointMethod = "POST"
  , endpointPath = "/v1/three_d_secure/authentications/{authentication}/cancel"
  , endpointTable = "stripe_post_three_dsecure_authentications_authentication_cancel"
  }

-- | Cancel a 3DS Authentication
postthreedsecureauthenticationsauthenticationcancel :: AppEnv -> StripeCall -> IO (Either Text Value)
postthreedsecureauthenticationsauthenticationcancel env call = runStripeRequest env postthreedsecureauthenticationsauthenticationcancelEndpoint call

postthreedsecureauthenticationsauthenticationsubmitEndpoint :: StripeEndpoint
postthreedsecureauthenticationsauthenticationsubmitEndpoint = StripeEndpoint
  { endpointResource = "three_d_secure"
  , endpointName = "PostThreeDSecureAuthenticationsAuthenticationSubmit"
  , endpointMethod = "POST"
  , endpointPath = "/v1/three_d_secure/authentications/{authentication}/submit"
  , endpointTable = "stripe_post_three_dsecure_authentications_authentication_submit"
  }

-- | Submit a 3DS Authentication
postthreedsecureauthenticationsauthenticationsubmit :: AppEnv -> StripeCall -> IO (Either Text Value)
postthreedsecureauthenticationsauthenticationsubmit env call = runStripeRequest env postthreedsecureauthenticationsauthenticationsubmitEndpoint call

threeDSecureEndpoints :: [StripeEndpoint]
threeDSecureEndpoints =
  [ getthreedsecureauthenticationsEndpoint
  , postthreedsecureauthenticationsEndpoint
  , getthreedsecureauthenticationsauthenticationEndpoint
  , postthreedsecureauthenticationsauthenticationcancelEndpoint
  , postthreedsecureauthenticationsauthenticationsubmitEndpoint
  ]

threeDSecureEndpointMap :: [(Text, StripeEndpoint)]
threeDSecureEndpointMap =
  [ ("GetThreeDSecureAuthentications", getthreedsecureauthenticationsEndpoint)
  , ("PostThreeDSecureAuthentications", postthreedsecureauthenticationsEndpoint)
  , ("GetThreeDSecureAuthenticationsAuthentication", getthreedsecureauthenticationsauthenticationEndpoint)
  , ("PostThreeDSecureAuthenticationsAuthenticationCancel", postthreedsecureauthenticationsauthenticationcancelEndpoint)
  , ("PostThreeDSecureAuthenticationsAuthenticationSubmit", postthreedsecureauthenticationsauthenticationsubmitEndpoint)
  ]
