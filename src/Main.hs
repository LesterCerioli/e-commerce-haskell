{-# LANGUAGE OverloadedStrings #-}

module Main where

import Network.Wai.Handler.Warp (run)
import Ecommerce.DB.Connection (mkPool, AppEnv(..))
import Ecommerce.API.Server (app)

main :: IO ()
main = do
  pool <- mkPool
  let env = AppEnv pool
  putStrLn "ec0mmerce-haskell running on http://localhost:7878"
  putStrLn "Swagger UI:    http://localhost:7878/"
  run 7878 (app env)
