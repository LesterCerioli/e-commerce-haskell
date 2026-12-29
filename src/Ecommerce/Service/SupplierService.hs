{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.SupplierService
  ( listSuppliers
  , getSupplier
  , createSupplier
  , updateSupplier
  , deleteSupplier
  ) where

import Database.PostgreSQL.Simple
import Ecommerce.DB.Connection (AppEnv, withConn)
import Ecommerce.Domain.Supplier

listSuppliers :: AppEnv -> IO [Supplier]
listSuppliers env = withConn env $ \conn ->
  query_ conn
    "SELECT id, name, email, phone, created_at FROM suppliers ORDER BY id"

getSupplier :: AppEnv -> Int -> IO (Maybe Supplier)
getSupplier env sid = withConn env $ \conn -> do
  rows <- query conn
    "SELECT id, name, email, phone, created_at FROM suppliers WHERE id = ?"
    (Only sid)
  pure $ case rows of
    [s] -> Just s
    _ -> Nothing

createSupplier :: AppEnv -> SupplierInput -> IO Supplier
createSupplier env input = withConn env $ \conn -> do
  rows <- query conn
    "INSERT INTO suppliers (name, email, phone) VALUES (?, ?, ?) RETURNING id, name, email, phone, created_at"
    (inputSupplierName input, inputSupplierEmail input, inputSupplierPhone input)
  case rows of
    [s] -> pure s
    _ -> fail "Failed to create supplier"

updateSupplier :: AppEnv -> Int -> SupplierInput -> IO (Maybe Supplier)
updateSupplier env sid input = withConn env $ \conn -> do
  rows <- query conn
    "UPDATE suppliers SET name = ?, email = ?, phone = ? WHERE id = ? RETURNING id, name, email, phone, created_at"
    (inputSupplierName input, inputSupplierEmail input, inputSupplierPhone input, sid)
  pure $ case rows of
    [s] -> Just s
    _ -> Nothing

deleteSupplier :: AppEnv -> Int -> IO Bool
deleteSupplier env sid = withConn env $ \conn -> do
  n <- execute conn "DELETE FROM suppliers WHERE id = ?" (Only sid)
  pure (n > 0)
