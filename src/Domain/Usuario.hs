-- Domain/Usuario.hs
{-# LANGUAGE DeriveGeneric      #-}
{-# LANGUAGE OverloadedStrings  #-}

module Domain.Usuario where

import GHC.Generics (Generic)
import Data.Aeson (ToJSON, FromJSON)
import Data.Text (Text)

-- Para creacion un gasto
data CreateUsuario = CreateUsuario
  { cuNombre             :: Text
  , cuDescripcionUsuario :: Text
  } deriving (Show, Generic)

-- DTO que devuelve
data UsuarioResponse = UsuarioResponse
  { urId                 :: Int
  , urNombre             :: Text
  , urDescripcionUsuario :: Text
  } deriving (Show, Generic)

instance FromJSON CreateUsuario
instance ToJSON   CreateUsuario
instance ToJSON   UsuarioResponse