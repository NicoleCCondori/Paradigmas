module EjercitacionMiyuki where

maximoEntreTres :: Int -> Int -> Int -> Int
maximoEntreTres a b c = ((max c) . (max b)) a
maximoEntreTres' :: Int -> Int -> Int -> Int
maximoEntreTres' a b c = max a (max b c)

minimoEntreTres :: Int -> Int -> Int -> Int
minimoEntreTres a b c = ((min c) . (min b)) a

dispersion a b c = maximoEntreTres a b c - minimoEntreTres a b c
-----------------------------------------------------------
diasParejos d1 d2 d3 = dispersion d1 d2 d3 < 30
diasLocos di d2 d3 = dispersion di d2 d3 > 100
-- 
diasNormales d1 d2 d3 = not (diasParejos d1 d2 d3) && not (diasLocos d1 d2 d3)

siguiente' x = x + 1

-- Aplicacion Parcial
dobleDelSiguiente = doble.siguiente
--(Number -> Number) = (Number -> Number) . (Number -> Number)
--(Number -> Number) = (Number -> Number)
siguiente x = x + 1 
doble x = x * 2
dobleDelSiguiente' = (*2).(+1) 

-- Listas y ordenSuperior
nuestroMap :: (a -> b) -> [a] -> [b]
nuestroMap cond [] = []
nuestroMap cond (x:xs) = cond x : nuestroMap cond xs

-- Dada una lista de tuits, queremos conocer ahora sólo los textos de los mismos
-- textos [("@elBarto", "yo no fui"), ("@krusty", "yo tampoco")]
--["yo no fui", "yo tampoco"]
textos:: [(String,String)] -> [String]
textos = map snd

-- Los tuits deben tener un contenido de, como máximo, 15 caracteres 
-- recortar [("@lorem", "Lorem ipsum dolor sit amet, consectetur adipiscing elit")]
-- [("@lorem", "Lorem ipsum dol")
recortar:: [(String,String)] -> [(String,String)]
recortar [] = []
recortar tuits = map recortarUnTuit tuits

recortarUnTuit :: (String, String) -> (String, String)
recortarUnTuit (usuario, texto) = (usuario, take 15 texto)

-- Ahora María quiere saber la cantidad de tuits cortos.
cantidadTuitsCortos:: [(String, String)] -> Int
cantidadTuitsCortos = length . filter tuitCorto 

tuitCorto::(String,String) -> Bool
tuitCorto = (<10).length.snd