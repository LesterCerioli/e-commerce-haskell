{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Domain.Payment where

import Data.Aeson (FromJSON, ToJSON)
import Data.Text (Text)
import Data.Time (UTCTime)
import Database.PostgreSQL.Simple (FromRow)
import GHC.Generics (Generic)
import Data.Swagger (ToSchema)
import Data.Scientific (Scientific)

data Payment = Payment
  { paymentId :: Int
  , paymentSaleId :: Int
  , paymentMethod :: Text
  , paymentAmount :: Scientific
  , paymentStatus :: Text
  , paymentPaidAt :: Maybe UTCTime
  , paymentCreatedAt :: Maybe UTCTime
  } deriving (Show, Eq, Generic)

instance ToJSON Payment
instance FromJSON Payment
instance ToSchema Payment
instance FromRow Payment

data PaymentInput = PaymentInput
  { inputPaymentSaleId :: Int
  , inputPaymentMethod :: Text
  , inputPaymentAmount :: Scientific
  , inputPaymentStatus :: Maybe Text
  } deriving (Show, Eq, Generic)

instance ToJSON PaymentInput
instance FromJSON PaymentInput
instance ToSchema PaymentInput
