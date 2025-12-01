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
{-# LANGUAGE TypeOperators              #-}

module Model.Usuario where

import Database.Persist.TH
import Data.Text (Text)
import Domain.Usuario (UsuarioResponse(..))
import Database.Persist.Sql (fromSqlKey, Entity(..))


--  persiste en la base (Postgre)
share [mkPersist sqlSettings, mkMigrate "migrateUsuario"] [persistLowerCase|
UsuarioEntity json
    nombre Text
    descripcionUsuario Text
    deriving Show
|]

-- Mapper para pasar de entidad(persistente) a response

entityToResponse :: Entity UsuarioEntity -> UsuarioResponse
entityToResponse (Entity key u) = UsuarioResponse
  (fromIntegral $ fromSqlKey key)
  (usuarioEntityNombre u)
  (usuarioEntityDescripcionUsuario u)