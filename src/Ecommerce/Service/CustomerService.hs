{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.CustomerService
  ( listCustomers
  , getCustomer
  , createCustomer
  , updateCustomer
  , deleteCustomer
  ) where

import Database.PostgreSQL.Simple
import Ecommerce.DB.Connection (AppEnv, withConn)
import Ecommerce.Domain.Customer

listCustomers :: AppEnv -> IO [Customer]
listCustomers env = withConn env $ \conn ->
  query_ conn
    "SELECT id, name, email, created_at FROM customers ORDER BY id"

getCustomer :: AppEnv -> Int -> IO (Maybe Customer)
getCustomer env cid = withConn env $ \conn -> do
  rows <- query conn
    "SELECT id, name, email, created_at FROM customers WHERE id = ?"
    (Only cid)
  pure $ case rows of
    [c] -> Just c
    _ -> Nothing

createCustomer :: AppEnv -> CustomerInput -> IO Customer
createCustomer env input = withConn env $ \conn -> do
  rows <- query conn
    "INSERT INTO customers (name, email) VALUES (?, ?) RETURNING id, name, email, created_at"
    (inputCustomerName input, inputCustomerEmail input)
  case rows of
    [c] -> pure c
    _ -> fail "Failed to create customer"

updateCustomer :: AppEnv -> Int -> CustomerInput -> IO (Maybe Customer)
updateCustomer env cid input = withConn env $ \conn -> do
  rows <- query conn
    "UPDATE customers SET name = ?, email = ? WHERE id = ? RETURNING id, name, email, created_at"
    (inputCustomerName input, inputCustomerEmail input, cid)
  pure $ case rows of
    [c] -> Just c
    _ -> Nothing

deleteCustomer :: AppEnv -> Int -> IO Bool
deleteCustomer env cid = withConn env $ \conn -> do
  n <- execute conn "DELETE FROM customers WHERE id = ?" (Only cid)
  pure (n > 0)
