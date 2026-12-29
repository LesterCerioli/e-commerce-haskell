{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Domain.Customer where

import Data.Aeson (FromJSON, ToJSON)
import Data.Text (Text)
import Data.Time (UTCTime)
import Database.PostgreSQL.Simple (FromRow)
import GHC.Generics (Generic)
import Data.Swagger (ToSchema)

data Customer = Customer
  { customerId :: Int
  , customerName :: Text
  , customerEmail :: Text
  , customerCreatedAt :: Maybe UTCTime
  } deriving (Show, Eq, Generic)

instance ToJSON Customer
instance FromJSON Customer
instance ToSchema Customer
instance FromRow Customer

data CustomerInput = CustomerInput
  { inputCustomerName :: Text
  , inputCustomerEmail :: Text
  } deriving (Show, Eq, Generic)

instance ToJSON CustomerInput
instance FromJSON CustomerInput
instance ToSchema CustomerInput
