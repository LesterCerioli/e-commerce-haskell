{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Domain.Product where

import Data.Aeson (FromJSON, ToJSON)
import Data.Text (Text)
import Data.Time (UTCTime)
import Database.PostgreSQL.Simple (FromRow)
import GHC.Generics (Generic)
import Data.Swagger (ToSchema)
import Data.Scientific (Scientific)

data Product = Product
  { productId :: Int
  , productName :: Text
  , productDescription :: Text
  , productPrice :: Scientific
  , productStock :: Int
  , productSupplierId :: Maybe Int
  , productCreatedAt :: Maybe UTCTime
  } deriving (Show, Eq, Generic)

instance ToJSON Product
instance FromJSON Product
instance ToSchema Product
instance FromRow Product

data ProductInput = ProductInput
  { inputProductName :: Text
  , inputProductDescription :: Text
  , inputProductPrice :: Scientific
  , inputProductStock :: Int
  , inputProductSupplierId :: Maybe Int
  } deriving (Show, Eq, Generic)

instance ToJSON ProductInput
instance FromJSON ProductInput
instance ToSchema ProductInput
