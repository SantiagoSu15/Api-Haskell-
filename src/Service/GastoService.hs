{-# LANGUAGE OverloadedStrings #-}

module Service.GastoService where

import Control.Monad.Trans.Except
import Control.Monad.Trans.Class (lift)
import Control.Monad.Except (throwError)
import Control.Monad.IO.Class (liftIO)
import Control.Monad (when)
import Data.Text (Text)
import qualified Data.Text as Text
import Data.Time.Clock (getCurrentTime)
import Database.Persist.Postgresql (SqlPersistT)
import Database.Persist.Sql (fromSqlKey)

import Domain.Gasto (CreateGasto(..), GastoResponse(..))
import Model.Gasto (GastoEntity(..))
import Repository.GastoRepository (addGasto)
import Repository.UsuarioRepository (getUsuarioById)


-- operaciones q llamaran los controllers

addGastoService :: Int -> CreateGasto -> SqlPersistT IO (Either Text GastoResponse)
addGastoService usuarioId cg = runExceptT $ do
  --  Buscar el user
  mUsuario <- lift $ getUsuarioById usuarioId
  case mUsuario of
    Nothing -> throwError "Usuario no encontrado"
    Just _  -> pure ()

  -- validar cosas basicas
  when (cgMonto cg <= 0) $
    throwError "El monto debe ser mayor a cero"

  when (Text.null $ cgDescripcion cg) $
    throwError "La descripción es obligatoria"

  now <- liftIO getCurrentTime
  when (cgFecha cg > now) $
    throwError "No se puede registrar un gasto en el futuro"

  -- Crear entidad y guardar
  let entidad = GastoEntity
        usuarioId
        (cgMonto cg)
        (cgCategoria cg)
        (cgDescripcion cg)
        (cgFecha cg)

  key <- lift $ addGasto entidad

  -- Response
  let gastoId = fromIntegral $ fromSqlKey key
  pure $ GastoResponse
    gastoId
    usuarioId
    (cgMonto cg)
    (cgCategoria cg)
    (cgDescripcion cg)
    (cgFecha cg)