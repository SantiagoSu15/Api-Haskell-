{-# LANGUAGE DataKinds #-}
{-# LANGUAGE TypeOperators #-}
{-# LANGUAGE OverloadedStrings #-}

module Controller.GastoController where

import Servant
import Control.Monad.IO.Class (liftIO)
import Database.Persist.Postgresql (ConnectionPool, runSqlPool)
import Data.Text (Text)
import Data.ByteString (ByteString)
import Data.Text.Encoding (encodeUtf8)
import qualified Data.ByteString.Lazy as BSL

import Domain.Gasto (CreateGasto, GastoResponse)
import Domain.Categoria (Categoria)
import Service.GastoService (addGastoService)
import Repository.GastoRepository
  ( getAllGastosByUser
  , getGastoByIdAndUser
  , deleteGastoByIdAndUser
  )

-- Clase de controlador para los gastos
type GastoAPI =
       -- GET /usuarios/:usuarioId/gastos
       Capture "usuarioId" Int :> "gastos" :> Get '[JSON] [GastoResponse]

       -- POST /usuarios/:usuarioId/gastos
  :<|> Capture "usuarioId" Int :> "gastos" :> ReqBody '[JSON] CreateGasto :> Post '[JSON] GastoResponse

       -- GET /usuarios/:usuarioId/gastos/:gastoId
  :<|> Capture "usuarioId" Int :> "gastos" :> Capture "gastoId" Int :> Get '[JSON] GastoResponse

       -- DELETE /usuarios/:usuarioId/gastos/:gastoId
  :<|> Capture "usuarioId" Int :> "gastos" :> Capture "gastoId" Int :> Delete '[JSON] NoContent


-- Handlers
gastoController :: ConnectionPool -> Server GastoAPI
gastoController pool =
       getGastosHandler
  :<|> createGastoHandler
  :<|> getGastoHandler
  :<|> deleteGastoHandler
  where
    -- GET gastos usuer
    getGastosHandler :: Int -> Handler [GastoResponse]
    getGastosHandler usuarioId = do
      gastos <- liftIO $ runSqlPool (getAllGastosByUser usuarioId) pool
      return gastos

    -- POST  gasto
    createGastoHandler :: Int -> CreateGasto -> Handler GastoResponse
    createGastoHandler usuarioId createGasto = do
      result <- liftIO $ runSqlPool (addGastoService usuarioId createGasto) pool
      case result of
        Left err -> throwError err400 { errBody = BSL.fromStrict $ encodeUtf8 err }
        Right gasto -> return gasto

    -- GET un gasto
    getGastoHandler :: Int -> Int -> Handler GastoResponse
    getGastoHandler usuarioId gastoId = do
      mGasto <- liftIO $ runSqlPool (getGastoByIdAndUser gastoId usuarioId) pool
      case mGasto of
        Nothing -> throwError err404 { errBody = "Gasto no encontrado" }
        Just gasto -> return gasto

    -- DELETE un gasto
    deleteGastoHandler :: Int -> Int -> Handler NoContent
    deleteGastoHandler usuarioId gastoId = do
      deleted <- liftIO $ runSqlPool (deleteGastoByIdAndUser gastoId usuarioId) pool
      if deleted
        then return NoContent
        else throwError err404 { errBody = "Gasto no encontrado" }



