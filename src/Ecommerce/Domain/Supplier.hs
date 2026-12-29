{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Domain.Supplier where

import Data.Aeson (FromJSON, ToJSON)
import Data.Text (Text)
import Data.Time (UTCTime)
import Database.PostgreSQL.Simple (FromRow)
import GHC.Generics (Generic)
import Data.Swagger (ToSchema)

data Supplier = Supplier
  { supplierId :: Int
  , supplierName :: Text
  , supplierEmail :: Text
  , supplierPhone :: Text
  , supplierCreatedAt :: Maybe UTCTime
  } deriving (Show, Eq, Generic)

instance ToJSON Supplier
instance FromJSON Supplier
instance ToSchema Supplier
instance FromRow Supplier

data SupplierInput = SupplierInput
  { inputSupplierName :: Text
  , inputSupplierEmail :: Text
  , inputSupplierPhone :: Text
  } deriving (Show, Eq, Generic)

instance ToJSON SupplierInput
instance FromJSON SupplierInput
instance ToSchema SupplierInput
