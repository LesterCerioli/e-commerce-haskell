{-# LANGUAGE OverloadedStrings #-}

module Ecommerce.DB.Connection
  ( AppEnv(..)
  , mkPool
  , withConn
  ) where

import Data.ByteString.Char8 (pack)
import Data.Maybe (fromMaybe)
import Data.Pool (Pool, defaultPoolConfig, newPool, withResource)
import Database.PostgreSQL.Simple (Connection, close, connectPostgreSQL)
import System.Environment (lookupEnv)

data AppEnv = AppEnv
  { appPool :: Pool Connection
  }

mkPool :: IO (Pool Connection)
mkPool = do
  host <- fromMaybe "127.0.0.1" <$> lookupEnv "DB_HOST"
  port <- fromMaybe "5555" <$> lookupEnv "DB_PORT"
  name <- fromMaybe "ecommerce" <$> lookupEnv "DB_NAME"
  user <- fromMaybe "ecommerce" <$> lookupEnv "DB_USER"
  pass <- fromMaybe "ecommerce" <$> lookupEnv "DB_PASSWORD"
  let connStr = "host=" ++ host
             ++ " port=" ++ port
             ++ " dbname=" ++ name
             ++ " user=" ++ user
             ++ " password=" ++ pass
  newPool $ defaultPoolConfig
    (connectPostgreSQL (pack connStr))
    close
    60
    10

withConn :: AppEnv -> (Connection -> IO a) -> IO a
withConn env = withResource (appPool env)
