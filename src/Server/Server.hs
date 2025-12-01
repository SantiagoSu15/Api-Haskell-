{-# LANGUAGE DataKinds #-}
{-# LANGUAGE TypeOperators #-}

module Server.Server (startApp) where

import Network.Wai.Handler.Warp (run)
import Servant
import Database.Persist.Postgresql (ConnectionPool)

import Controller.GastoController (GastoAPI, gastoController)
import Config.PostgreDatabase (initDatabase)

-- ruta de la api /api/v1
-- no olvidar si s eponen mas controllers poner :<|> por ejmeplo: (UsuarioAPI :<|> GastoAPI)
type API = "haskellGastos" :> "v1" :> GastoAPI

-- Une la API con los handlers/controllers
-- no olvidar si se ponen mas controllers poner :<|> por ejemplo:  usuarioServer pool :<|> gastoServer pool
server :: ConnectionPool -> Server API
server pool = gastoController pool

-- Convierte la API + server en una aplicación WAI
app :: ConnectionPool -> Application
app pool = serve (Proxy :: Proxy API) (server pool)

--  arranque de la aplicación
startApp :: IO ()
startApp = do
  pool <- initDatabase

  let port = 8080
  putStrLn ""
  putStrLn $ " Servidor corriendo en http://localhost:" ++ show port
  putStrLn $ " API disponible en http://localhost:" ++ show port ++ "/api/v1"
  putStrLn ""

  run port (app pool)
