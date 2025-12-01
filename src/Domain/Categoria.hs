{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE OverloadedStrings  #-}

module Domain.Categoria where

import GHC.Generics (Generic)
import Data.Aeson (ToJSON, FromJSON)


-- Clae categoria q puede ser un gasto
data Categoria = Comida | Pasajes | Suscripciones | Personales | Todos
  deriving (Show, Read, Eq, Enum, Bounded, Generic)

instance ToJSON Categoria
instance FromJSON Categoria