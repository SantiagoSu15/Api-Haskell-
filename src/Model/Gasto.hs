{-# LANGUAGE EmptyDataDecls             #-}
{-# LANGUAGE FlexibleContexts           #-}
{-# LANGUAGE GADTs                      #-}
{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE MultiParamTypeClasses      #-}
{-# LANGUAGE OverloadedStrings          #-}
{-# LANGUAGE QuasiQuotes                #-}
{-# LANGUAGE TemplateHaskell            #-}
{-# LANGUAGE TypeFamilies               #-}
{-# LANGUAGE DerivingStrategies         #-}
{-# LANGUAGE StandaloneDeriving         #-}
{-# LANGUAGE UndecidableInstances       #-}
{-# LANGUAGE DataKinds                  #-}
{-# LANGUAGE FlexibleInstances          #-}

module Model.Gasto where

import Database.Persist.TH
import Data.Text (Text)
import Data.Time (UTCTime)
import Domain.Categoria (Categoria)
import Domain.Gasto (GastoResponse(..))
import Database.Persist.Sql (fromSqlKey, Entity(..))
import Model.Categoria ()

-- Lo que  persiste en la base (Postgre)

share [mkPersist sqlSettings, mkMigrate "migrateGasto"] [persistLowerCase|
GastoEntity json
    usuarioIdGasto Int
    monto Double
    categoria Categoria
    descripcionGasto Text
    fecha UTCTime
    deriving Show
|]


-- Mapper para pasar de entidad(persistente) a response
entityToResponse :: Entity GastoEntity -> GastoResponse
entityToResponse (Entity key entidad) = GastoResponse
  (fromIntegral $ fromSqlKey key)
  (fromIntegral $ gastoEntityUsuarioIdGasto entidad)
  (gastoEntityMonto entidad)
  (gastoEntityCategoria entidad)
  (gastoEntityDescripcionGasto entidad)
  (gastoEntityFecha entidad)
