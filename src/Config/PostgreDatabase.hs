    {-# LANGUAGE OverloadedStrings #-}

    module Config.PostgreDatabase where

    import Database.Persist.Postgresql
    import Control.Monad.Logger (runStdoutLoggingT)
    import Data.Text (Text, pack)
    import qualified Data.Text as T
    import Data.Text.Encoding (encodeUtf8)
    import System.Environment (lookupEnv)
    import Data.Maybe (fromMaybe)

    import Model.Gasto (migrateGasto)
    import Model.Usuario (migrateUsuario)

    data DBConfig = DBConfig
      { dbHost     :: Text
      , dbName     :: Text
      , dbUser     :: Text
      , dbPassword :: Text
      , dbPort     :: Int
      , dbPoolSize :: Int
      } deriving (Show)

    -- Cargar configuración desde variables de entorno
    loadDBConfigFromEnv :: IO DBConfig
    loadDBConfigFromEnv = do
      host <- getEnvWithDefault "DB_HOST" "localhost"
      name <- getEnvWithDefault "DB_NAME" "postgres"
      user <- getEnvWithDefault "DB_USER" "postgres"
      pass <- getEnvWithDefault "DB_PASSWORD" "postgres"
      port <- read <$> getEnvWithDefault "DB_PORT" "5432"
      poolSize <- read <$> getEnvWithDefault "DB_POOL_SIZE" "10"

      return $ DBConfig
        { dbHost = pack host
        , dbName = pack name
        , dbUser = pack user
        , dbPassword = pack pass
        , dbPort = port
        , dbPoolSize = poolSize
        }

    -- Helper para obtener variables de entorno con valor por defecto
    getEnvWithDefault :: String -> String -> IO String
    getEnvWithDefault key defaultVal = do
      mVal <- lookupEnv key
      return $ fromMaybe defaultVal mVal

    -- Construye el connection string
    connectionString :: DBConfig -> ConnectionString
    connectionString config = encodeUtf8 $
      "host=" <> dbHost config <>
      " dbname=" <> dbName config <>
      " user=" <> dbUser config <>
      " password=" <> dbPassword config <>
      " port=" <> pack (show $ dbPort config)

    -- Crea el pool de conexiones
    createPool :: DBConfig -> IO ConnectionPool
    createPool config = do
      putStrLn $ "Conectando a: " <> T.unpack (dbHost config)
      runStdoutLoggingT $
        createPostgresqlPool
          (connectionString config)
          (dbPoolSize config)

    -- Ejecuta las migraciones
    runMigrations :: ConnectionPool -> IO ()
    runMigrations pool = do
      putStrLn " Ejecutando migraciones..."
      runSqlPool migrations pool
      putStrLn "Migraciones completadas"
      where
        migrations = do
          runMigration migrateGasto
          runMigration migrateUsuario

    -- Función helper para inicializar
    initDatabase :: IO ConnectionPool
    initDatabase = do
      putStrLn "Inicializando base de datos..."
      config <- loadDBConfigFromEnv
      pool <- createPool config
      runMigrations pool
      putStrLn "Base de datos lista!"
      return pool