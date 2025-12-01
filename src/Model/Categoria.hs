{-# LANGUAGE OverloadedStrings #-}

module Model.Categoria where

import Database.Persist.Sql (PersistField(..), PersistValue(..), PersistFieldSql(..), SqlType(..))
import Data.Text (Text)
import Domain.Categoria (Categoria(..))



-- Categoria que persiste en la base (Postgre)
instance PersistField Categoria where
    toPersistValue Comida         = PersistText "Comida"
    toPersistValue Pasajes        = PersistText "Pasajes"
    toPersistValue Suscripciones  = PersistText "Suscripciones"
    toPersistValue Personales     = PersistText "Personales"
    toPersistValue Todos          = PersistText "Todos"

    fromPersistValue (PersistText t) = case t of
        "Comida"        -> Right Comida
        "Pasajes"       -> Right Pasajes
        "Suscripciones" -> Right Suscripciones
        "Personales"    -> Right Personales
        "Todos"         -> Right Todos
        _               -> Left $ "Categoria inválida: " <> t
    fromPersistValue _ = Left "Categoria debe ser PersistText"

instance PersistFieldSql Categoria where
    sqlType _ = SqlString