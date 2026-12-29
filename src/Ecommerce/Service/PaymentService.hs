{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.Service.PaymentService
  ( listPayments
  , getPayment
  , createPayment
  , updatePayment
  , deletePayment
  ) where

import Data.Maybe (fromMaybe)
import Database.PostgreSQL.Simple
import Ecommerce.DB.Connection (AppEnv, withConn)
import Ecommerce.Domain.Payment

listPayments :: AppEnv -> IO [Payment]
listPayments env = withConn env $ \conn ->
  query_ conn
    "SELECT id, sale_id, method, amount, status, paid_at, created_at FROM payments ORDER BY id"

getPayment :: AppEnv -> Int -> IO (Maybe Payment)
getPayment env pid = withConn env $ \conn -> do
  rows <- query conn
    "SELECT id, sale_id, method, amount, status, paid_at, created_at FROM payments WHERE id = ?"
    (Only pid)
  pure $ case rows of
    [p] -> Just p
    _ -> Nothing

createPayment :: AppEnv -> PaymentInput -> IO Payment
createPayment env input = withConn env $ \conn -> do
  let status = fromMaybe "pending" (inputPaymentStatus input)
  rows <- query conn
    "INSERT INTO payments (sale_id, method, amount, status, paid_at) VALUES (?, ?, ?, ?, CASE WHEN ? = 'paid' THEN NOW() ELSE NULL END) RETURNING id, sale_id, method, amount, status, paid_at, created_at"
    ( inputPaymentSaleId input
    , inputPaymentMethod input
    , inputPaymentAmount input
    , status
    , status
    )
  case rows of
    [p] -> pure p
    _ -> fail "Failed to create payment"

updatePayment :: AppEnv -> Int -> PaymentInput -> IO (Maybe Payment)
updatePayment env pid input = withConn env $ \conn -> do
  let status = fromMaybe "pending" (inputPaymentStatus input)
  rows <- query conn
    "UPDATE payments SET sale_id = ?, method = ?, amount = ?, status = ?, paid_at = CASE WHEN ? = 'paid' THEN NOW() ELSE paid_at END WHERE id = ? RETURNING id, sale_id, method, amount, status, paid_at, created_at"
    ( inputPaymentSaleId input
    , inputPaymentMethod input
    , inputPaymentAmount input
    , status
    , status
    , pid
    )
  pure $ case rows of
    [p] -> Just p
    _ -> Nothing

deletePayment :: AppEnv -> Int -> IO Bool
deletePayment env pid = withConn env $ \conn -> do
  n <- execute conn "DELETE FROM payments WHERE id = ?" (Only pid)
  pure (n > 0)
