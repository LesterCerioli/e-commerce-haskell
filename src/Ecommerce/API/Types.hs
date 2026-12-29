{-# LANGUAGE DataKinds #-}
{-# LANGUAGE TypeOperators #-}

module Ecommerce.API.Types where

import Data.Text (Text)
import Servant
import Ecommerce.Domain.Customer
import Ecommerce.Domain.Supplier
import Ecommerce.Domain.Product
import Ecommerce.Domain.Sale
import Ecommerce.Domain.Payment

type HealthAPI = "health" :> Get '[PlainText] Text

type CustomersAPI =
       "customers" :> Get '[JSON] [Customer]
  :<|> "customers" :> Capture "id" Int :> Get '[JSON] Customer
  :<|> "customers" :> ReqBody '[JSON] CustomerInput :> PostCreated '[JSON] Customer
  :<|> "customers" :> Capture "id" Int :> ReqBody '[JSON] CustomerInput :> Put '[JSON] Customer
  :<|> "customers" :> Capture "id" Int :> DeleteNoContent

type SuppliersAPI =
       "suppliers" :> Get '[JSON] [Supplier]
  :<|> "suppliers" :> Capture "id" Int :> Get '[JSON] Supplier
  :<|> "suppliers" :> ReqBody '[JSON] SupplierInput :> PostCreated '[JSON] Supplier
  :<|> "suppliers" :> Capture "id" Int :> ReqBody '[JSON] SupplierInput :> Put '[JSON] Supplier
  :<|> "suppliers" :> Capture "id" Int :> DeleteNoContent

type ProductsAPI =
       "products" :> Get '[JSON] [Product]
  :<|> "products" :> Capture "id" Int :> Get '[JSON] Product
  :<|> "products" :> ReqBody '[JSON] ProductInput :> PostCreated '[JSON] Product
  :<|> "products" :> Capture "id" Int :> ReqBody '[JSON] ProductInput :> Put '[JSON] Product
  :<|> "products" :> Capture "id" Int :> DeleteNoContent

type SalesAPI =
       "sales" :> Get '[JSON] [Sale]
  :<|> "sales" :> Capture "id" Int :> Get '[JSON] SaleWithItems
  :<|> "sales" :> ReqBody '[JSON] SaleInput :> PostCreated '[JSON] SaleWithItems
  :<|> "sales" :> Capture "id" Int :> DeleteNoContent

type PaymentsAPI =
       "payments" :> Get '[JSON] [Payment]
  :<|> "payments" :> Capture "id" Int :> Get '[JSON] Payment
  :<|> "payments" :> ReqBody '[JSON] PaymentInput :> PostCreated '[JSON] Payment
  :<|> "payments" :> Capture "id" Int :> ReqBody '[JSON] PaymentInput :> Put '[JSON] Payment
  :<|> "payments" :> Capture "id" Int :> DeleteNoContent

type API =
  HealthAPI
  :<|> CustomersAPI
  :<|> SuppliersAPI
  :<|> ProductsAPI
  :<|> SalesAPI
  :<|> PaymentsAPI
