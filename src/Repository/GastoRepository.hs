module Repository.GastoRepository where

import Database.Persist
import Database.Persist.Postgresql
import Database.Persist.Sql (toSqlKey, fromSqlKey, SqlPersistT)  --
import Model.Gasto
import Domain.Gasto (GastoResponse)
import Model.Gasto (entityToResponse)


-- las operaciones basicas q se pueden hacer en los servicios con relacion a la base

getAllGastosByUser :: Int -> SqlPersistT IO [GastoResponse]  --
getAllGastosByUser userId = do
    entities <- selectList [GastoEntityUsuarioIdGasto ==. userId] []
    return $ map entityToResponse entities

addGasto :: GastoEntity -> SqlPersistT IO (Key GastoEntity)
addGasto = insert

getGastoByIdAndUser :: Int -> Int -> SqlPersistT IO (Maybe GastoResponse)  --
getGastoByIdAndUser gastoId userId = do
    mEntity <- selectFirst
        [ GastoEntityId ==. toSqlKey (fromIntegral gastoId)
        , GastoEntityUsuarioIdGasto ==. userId
        ] []
    return $ entityToResponse <$> mEntity

deleteGastoByIdAndUser :: Int -> Int -> SqlPersistT IO Bool  --
deleteGastoByIdAndUser gastoId userId = do
    count <- deleteWhereCount
        [ GastoEntityId ==. toSqlKey (fromIntegral gastoId)
        , GastoEntityUsuarioIdGasto ==. userId
        ]
    return (count > 0)