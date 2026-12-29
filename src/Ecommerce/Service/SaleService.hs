{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.SaleService
  ( listSales
  , getSale
  , createSale
  , deleteSale
  ) where

import Control.Monad (forM)
import Data.Maybe (fromMaybe)
import Data.Scientific (Scientific)
import Database.PostgreSQL.Simple
import Ecommerce.DB.Connection (AppEnv, withConn)
import Ecommerce.Domain.Sale

listSales :: AppEnv -> IO [Sale]
listSales env = withConn env $ \conn ->
  query_ conn
    "SELECT id, customer_id, total_amount, status, created_at FROM sales ORDER BY id"

getSale :: AppEnv -> Int -> IO (Maybe SaleWithItems)
getSale env sid = withConn env $ \conn -> do
  saleRows <- query conn
    "SELECT id, customer_id, total_amount, status, created_at FROM sales WHERE id = ?"
    (Only sid)
  case saleRows of
    [s] -> do
      saleItems <- query conn
        "SELECT id, sale_id, product_id, quantity, unit_price FROM sale_items WHERE sale_id = ? ORDER BY id"
        (Only sid)
      pure $ Just (SaleWithItems s saleItems)
    _ -> pure Nothing

createSale :: AppEnv -> SaleInput -> IO SaleWithItems
createSale env input = withConn env $ \conn -> withTransaction conn $ do
  let total = sum [ inputSaleItemUnitPrice i * fromIntegral (inputSaleItemQuantity i)
                  | i <- inputSaleItems input
                  ] :: Scientific
      status = fromMaybe "pending" (inputSaleStatus input)
  saleRows <- query conn
    "INSERT INTO sales (customer_id, total_amount, status) VALUES (?, ?, ?) RETURNING id, customer_id, total_amount, status, created_at"
    (inputSaleCustomerId input, total, status)
  case saleRows of
    [s] -> do
      let sid = saleId s
      insertedItems <- forM (inputSaleItems input) $ \item -> do
        rows <- query conn
          "INSERT INTO sale_items (sale_id, product_id, quantity, unit_price) VALUES (?, ?, ?, ?) RETURNING id, sale_id, product_id, quantity, unit_price"
          (sid, inputSaleItemProductId item, inputSaleItemQuantity item, inputSaleItemUnitPrice item)
        case rows of
          [r] -> pure r
          _ -> fail "Failed to create sale item"
      pure (SaleWithItems s insertedItems)
    _ -> fail "Failed to create sale"

deleteSale :: AppEnv -> Int -> IO Bool
deleteSale env sid = withConn env $ \conn -> do
  n <- execute conn "DELETE FROM sales WHERE id = ?" (Only sid)
  pure (n > 0)
