{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Domain.Sale where

import Data.Aeson (FromJSON, ToJSON)
import Data.Text (Text)
import Data.Time (UTCTime)
import Database.PostgreSQL.Simple (FromRow)
import GHC.Generics (Generic)
import Data.Swagger (ToSchema)
import Data.Scientific (Scientific)

data Sale = Sale
  { saleId :: Int
  , saleCustomerId :: Int
  , saleTotalAmount :: Scientific
  , saleStatus :: Text
  , saleCreatedAt :: Maybe UTCTime
  } deriving (Show, Eq, Generic)

instance ToJSON Sale
instance FromJSON Sale
instance ToSchema Sale
instance FromRow Sale

data SaleItemInput = SaleItemInput
  { inputSaleItemProductId :: Int
  , inputSaleItemQuantity :: Int
  , inputSaleItemUnitPrice :: Scientific
  } deriving (Show, Eq, Generic)

instance ToJSON SaleItemInput
instance FromJSON SaleItemInput
instance ToSchema SaleItemInput

data SaleInput = SaleInput
  { inputSaleCustomerId :: Int
  , inputSaleStatus :: Maybe Text
  , inputSaleItems :: [SaleItemInput]
  } deriving (Show, Eq, Generic)

instance ToJSON SaleInput
instance FromJSON SaleInput
instance ToSchema SaleInput

data SaleItem = SaleItem
  { saleItemId :: Int
  , saleItemSaleId :: Int
  , saleItemProductId :: Int
  , saleItemQuantity :: Int
  , saleItemUnitPrice :: Scientific
  } deriving (Show, Eq, Generic)

instance ToJSON SaleItem
instance FromJSON SaleItem
instance ToSchema SaleItem
instance FromRow SaleItem

data SaleWithItems = SaleWithItems
  { sale :: Sale
  , items :: [SaleItem]
  } deriving (Show, Eq, Generic)

instance ToJSON SaleWithItems
instance FromJSON SaleWithItems
instance ToSchema SaleWithItems
