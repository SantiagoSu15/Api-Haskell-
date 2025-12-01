module Service.UsuarioService where

import Database.Persist
import Database.Persist.Postgresql
import Database.Persist.Sql (toSqlKey, SqlPersistT)
import Model.Usuario
import Domain.Usuario

-- operaciones q llamaran los controllers

crearUsuario :: CreateUsuario -> SqlPersistT IO (Key UsuarioEntity)
crearUsuario cu = insert $ UsuarioEntity
  (cuNombre cu)
  (cuDescripcionUsuario cu)