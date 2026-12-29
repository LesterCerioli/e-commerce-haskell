{-# LANGUAGE DataKinds #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeOperators #-}

module Ecommerce.API.Server
  ( app
  , apiProxy
  ) where

import Control.Monad.IO.Class (liftIO)
import qualified Data.ByteString.Lazy as LBS
import Data.Proxy (Proxy(..))
import Data.Swagger (Swagger)
import Data.Text (Text)
import qualified Data.Text as T
import qualified Data.Text.Encoding as TE
import Network.Wai (Application, pathInfo, responseLBS)
import Network.HTTP.Types (status200, status404)
import Servant
import Servant.Swagger (toSwagger)

import Ecommerce.API.Types
import Ecommerce.DB.Connection (AppEnv)
import Ecommerce.Domain.Customer
import Ecommerce.Domain.Supplier
import Ecommerce.Domain.Product
import Ecommerce.Domain.Sale
import Ecommerce.Domain.Payment
import qualified Ecommerce.Service.CustomerService as CS
import qualified Ecommerce.Service.SupplierService as SS
import qualified Ecommerce.Service.ProductService as PS
import qualified Ecommerce.Service.SaleService as SalesS
import qualified Ecommerce.Service.PaymentService as PayS

apiProxy :: Proxy API
apiProxy = Proxy

type DocsAPI = "swagger.json" :> Get '[JSON] Swagger
type WithDocs = DocsAPI :<|> API :<|> "docs" :> Raw :<|> Raw

server :: AppEnv -> Server API
server env =
       healthH
  :<|> customersH
  :<|> suppliersH
  :<|> productsH
  :<|> salesH
  :<|> paymentsH
  where
    healthH :: Handler Text
    healthH = pure "ok"

    customersH :: Server CustomersAPI
    customersH =
           liftIO (CS.listCustomers env)
      :<|> (\cid -> do
              m <- liftIO (CS.getCustomer env cid)
              maybe (throwError err404 { errBody = "Customer not found" }) pure m)
      :<|> (\input -> liftIO (CS.createCustomer env input))
      :<|> (\cid input -> do
              m <- liftIO (CS.updateCustomer env cid input)
              maybe (throwError err404 { errBody = "Customer not found" }) pure m)
      :<|> (\cid -> do
              ok <- liftIO (CS.deleteCustomer env cid)
              if ok then pure NoContent else throwError err404 { errBody = "Customer not found" })

    suppliersH :: Server SuppliersAPI
    suppliersH =
           liftIO (SS.listSuppliers env)
      :<|> (\sid -> do
              m <- liftIO (SS.getSupplier env sid)
              maybe (throwError err404 { errBody = "Supplier not found" }) pure m)
      :<|> (\input -> liftIO (SS.createSupplier env input))
      :<|> (\sid input -> do
              m <- liftIO (SS.updateSupplier env sid input)
              maybe (throwError err404 { errBody = "Supplier not found" }) pure m)
      :<|> (\sid -> do
              ok <- liftIO (SS.deleteSupplier env sid)
              if ok then pure NoContent else throwError err404 { errBody = "Supplier not found" })

    productsH :: Server ProductsAPI
    productsH =
           liftIO (PS.listProducts env)
      :<|> (\pid -> do
              m <- liftIO (PS.getProduct env pid)
              maybe (throwError err404 { errBody = "Product not found" }) pure m)
      :<|> (\input -> liftIO (PS.createProduct env input))
      :<|> (\pid input -> do
              m <- liftIO (PS.updateProduct env pid input)
              maybe (throwError err404 { errBody = "Product not found" }) pure m)
      :<|> (\pid -> do
              ok <- liftIO (PS.deleteProduct env pid)
              if ok then pure NoContent else throwError err404 { errBody = "Product not found" })

    salesH :: Server SalesAPI
    salesH =
           liftIO (SalesS.listSales env)
      :<|> (\sid -> do
              m <- liftIO (SalesS.getSale env sid)
              maybe (throwError err404 { errBody = "Sale not found" }) pure m)
      :<|> (\input -> liftIO (SalesS.createSale env input))
      :<|> (\sid -> do
              ok <- liftIO (SalesS.deleteSale env sid)
              if ok then pure NoContent else throwError err404 { errBody = "Sale not found" })

    paymentsH :: Server PaymentsAPI
    paymentsH =
           liftIO (PayS.listPayments env)
      :<|> (\pid -> do
              m <- liftIO (PayS.getPayment env pid)
              maybe (throwError err404 { errBody = "Payment not found" }) pure m)
      :<|> (\input -> liftIO (PayS.createPayment env input))
      :<|> (\pid input -> do
              m <- liftIO (PayS.updatePayment env pid input)
              maybe (throwError err404 { errBody = "Payment not found" }) pure m)
      :<|> (\pid -> do
              ok <- liftIO (PayS.deletePayment env pid)
              if ok then pure NoContent else throwError err404 { errBody = "Payment not found" })

swaggerDoc :: Swagger
swaggerDoc = toSwagger apiProxy

swaggerUI :: Server Raw
swaggerUI = Tagged $ \_req respond ->
  respond $ responseLBS status200 [("Content-Type", "text/html; charset=utf-8")] swaggerHtml

swaggerHtml :: LBS.ByteString
swaggerHtml = LBS.fromStrict $ TE.encodeUtf8 $ T.unlines
  [ "<!doctype html>"
  , "<html>"
  , "<head>"
  , "  <meta charset=\"utf-8\"/>"
  , "  <title>ec0mmerce-haskell API</title>"
  , "  <link rel=\"stylesheet\" href=\"https://unpkg.com/swagger-ui-dist@5/swagger-ui.css\" />"
  , "</head>"
  , "<body>"
  , "  <div id=\"swagger-ui\"></div>"
  , "  <script src=\"https://unpkg.com/swagger-ui-dist@5/swagger-ui-bundle.js\"></script>"
  , "  <script>"
  , "    window.ui = SwaggerUIBundle({"
  , "      url: '/swagger.json',"
  , "      dom_id: '#swagger-ui'"
  , "    });"
  , "  </script>"
  , "</body>"
  , "</html>"
  ]

app :: AppEnv -> Application
app env = serve (Proxy :: Proxy WithDocs) $
       pure swaggerDoc
  :<|> server env
  :<|> swaggerUI
  :<|> swaggerUI
