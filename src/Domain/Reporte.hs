{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE TypeOperators #-}
{-# LANGUAGE OverloadedStrings #-}

module Domain.Reporte where


import GHC.Generics (Generic)
import Data.Aeson (ToJSON, FromJSON)
import Data.Text (Text)
import Data.Text
import Data.Time (UTCTime)
import Servant.API


import Domain.Categoria
import Domain.Gasto
import Domain.Usuario


-- Clase Reporte



data Reporte = Reporte
  { reporteId ::  Int
  , nombreUsuario :: Text
  , monto :: Double
  , categoria :: Categoria
  ,fecha :: UTCTime
  } deriving (Show, Generic)




instance ToJSON Reporte
instance FromJSON Reporte
