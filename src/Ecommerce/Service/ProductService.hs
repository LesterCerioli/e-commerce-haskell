{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.ProductService
  ( listProducts
  , getProduct
  , createProduct
  , updateProduct
  , deleteProduct
  ) where

import Database.PostgreSQL.Simple
import Ecommerce.DB.Connection (AppEnv, withConn)
import Ecommerce.Domain.Product

listProducts :: AppEnv -> IO [Product]
listProducts env = withConn env $ \conn ->
  query_ conn
    "SELECT id, name, description, price, stock, supplier_id, created_at FROM products ORDER BY id"

getProduct :: AppEnv -> Int -> IO (Maybe Product)
getProduct env pid = withConn env $ \conn -> do
  rows <- query conn
    "SELECT id, name, description, price, stock, supplier_id, created_at FROM products WHERE id = ?"
    (Only pid)
  pure $ case rows of
    [p] -> Just p
    _ -> Nothing

createProduct :: AppEnv -> ProductInput -> IO Product
createProduct env input = withConn env $ \conn -> do
  rows <- query conn
    "INSERT INTO products (name, description, price, stock, supplier_id) VALUES (?, ?, ?, ?, ?) RETURNING id, name, description, price, stock, supplier_id, created_at"
    ( inputProductName input
    , inputProductDescription input
    , inputProductPrice input
    , inputProductStock input
    , inputProductSupplierId input
    )
  case rows of
    [p] -> pure p
    _ -> fail "Failed to create product"

updateProduct :: AppEnv -> Int -> ProductInput -> IO (Maybe Product)
updateProduct env pid input = withConn env $ \conn -> do
  rows <- query conn
    "UPDATE products SET name = ?, description = ?, price = ?, stock = ?, supplier_id = ? WHERE id = ? RETURNING id, name, description, price, stock, supplier_id, created_at"
    ( inputProductName input
    , inputProductDescription input
    , inputProductPrice input
    , inputProductStock input
    , inputProductSupplierId input
    , pid
    )
  pure $ case rows of
    [p] -> Just p
    _ -> Nothing

deleteProduct :: AppEnv -> Int -> IO Bool
deleteProduct env pid = withConn env $ \conn -> do
  n <- execute conn "DELETE FROM products WHERE id = ?" (Only pid)
  pure (n > 0)
