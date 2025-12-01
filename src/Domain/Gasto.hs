-- Domain/Gasto.hs
{-# LANGUAGE DeriveGeneric       #-}
{-# LANGUAGE OverloadedStrings   #-}

module Domain.Gasto where

import GHC.Generics (Generic)
import Data.Aeson (ToJSON, FromJSON)
import Data.Text (Text)
import Data.Time (UTCTime)
import Domain.Categoria (Categoria)



-- Clase para crear un gasto
data CreateGasto = CreateGasto
  { cgUsuarioIdGasto :: Int
  , cgMonto          :: Double
  , cgCategoria      :: Categoria
  , cgDescripcion    :: Text
  , cgFecha          :: UTCTime
  } deriving (Show, Eq, Generic)


-- DTO q devuelve despues e consultar un gasto
data GastoResponse = GastoResponse
  { grId             :: Int
  , grUsuarioIdGasto :: Int
  , grMonto          :: Double
  , grCategoria      :: Categoria
  , grDescripcion    :: Text
  , grFecha          :: UTCTime
  } deriving (Show, Eq, Generic)

instance FromJSON CreateGasto
instance ToJSON   CreateGasto
instance ToJSON   GastoResponse