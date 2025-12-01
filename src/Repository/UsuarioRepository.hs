module Repository.UsuarioRepository where

import Database.Persist
import Database.Persist.Postgresql
import Database.Persist.Sql (toSqlKey, SqlPersistT)
import Model.Usuario
import Domain.Usuario

-- las operaciones basicas q se pueden hacer en los servicios con relacion a la base


getUsuarioById :: Int -> SqlPersistT IO (Maybe UsuarioResponse)  --
getUsuarioById uid = do
  mEntity <- get (toSqlKey $ fromIntegral uid :: Key UsuarioEntity)
  return $ case mEntity of
    Nothing -> Nothing
    Just u  -> Just $ UsuarioResponse
                 (fromIntegral uid)
                 (usuarioEntityNombre u)
                 (usuarioEntityDescripcionUsuario u)




