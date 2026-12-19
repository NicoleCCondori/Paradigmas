data Personaje = UnPersonaje { 
    nombre :: String, 
    salud :: Float, 
    elementos :: [Elemento], 
    anioPresente :: Int 
}deriving (Show, Eq)

data Elemento = UnElemento { 
    tipo :: String, 
    ataque :: (Personaje-> Personaje), 
    defensa :: (Personaje-> Personaje) 
} 

instance Show Elemento where
  show = tipo

instance Eq Elemento where
  (==) elemento1 elemento2 = tipo elemento1 == tipo elemento2

-- Punto 1
mandarAlAnio :: Int -> Personaje -> Personaje
mandarAlAnio anio personaje = personaje {anioPresente = anio}

meditar :: Personaje -> Personaje
meditar  = modificarSalud (*1.5)

modificarSalud :: (Float -> Float) -> Personaje -> Personaje
modificarSalud delta personaje = personaje{salud = delta . salud $ personaje}

causarDanio :: Float -> Personaje -> Personaje
causarDanio danio = modificarSalud (max 0 . flip (-) danio)

-- Punto 2
esMalvado :: Personaje -> Bool
esMalvado = any (esDeTipo "Maldad") . elementos

esDeTipo :: String -> Elemento -> Bool
esDeTipo palabra elemento = tipo elemento == palabra


danioQueProduce :: Personaje -> Elemento -> Float
danioQueProduce personaje elemento = salud personaje - salud (ataque elemento personaje)

enemigosMortales :: Personaje -> [Personaje] -> [Personaje]
enemigosMortales personaje enemigos = filter (puedenMatarlo personaje) enemigos

puedenMatarlo :: Personaje -> Personaje -> Bool
puedenMatarlo personaje enemigo = (any (tieneAtaqueMortal personaje) . elementos) enemigo

tieneAtaqueMortal :: Personaje -> Elemento -> Bool
tieneAtaqueMortal personaje elemento = danioQueProduce personaje elemento == salud personaje

tieneAtaqueMortal' :: Personaje -> Elemento -> Bool
tieneAtaqueMortal' personaje elemento = (estaMuerto . ataque elemento) personaje
estaMuerto :: Personaje -> Bool
estaMuerto  = ((==0).salud)

-- Punto 3
-- Personajes y Elementos
concentracion :: Int -> Elemento
concentracion nivelConcentracion =  UnElemento {
    tipo = "Magia",
    ataque = id, -- no dice nada
    defensa = (!! nivelConcentracion) . iterate meditar
}

esBirrosMalvados :: Int -> [Elemento]
esBirrosMalvados cantidad = replicate cantidad unEsBirro

unEsBirro :: Elemento
unEsBirro = UnElemento "Maldad" (causarDanio 1) id

jack :: Personaje
jack = UnPersonaje "Jack" 300 [concentracion 3, katanaMagica] 200

katanaMagica :: Elemento
katanaMagica = UnElemento "Magia" (causarDanio 100) id

aku :: Int -> Float -> Personaje
aku anio saludInicial = UnPersonaje{nombre="aku", anioPresente = anio, 
                        salud = saludInicial, 
                        elementos = concentracion 4 : portalAlFuturoDesde anio : esBirrosMalvados (100 * anio)}
portalAlFuturoDesde anio = UnElemento "Magia" (mandarAlAnio anioFuturo) (aku anioFuturo.salud)
  where anioFuturo = anio + 2800

-- Punto 4
luchar :: Personaje -> Personaje -> (Personaje, Personaje)
luchar atacante defensor
  | estaMuerto atacante = (defensor, atacante)
  | otherwise = luchar proxAtacante proxDefensor
  where proxAtacante = usarElementos ataque defensor (elementos atacante)
        proxDefensor = usarElementos defensa atacante (elementos atacante)

usarElementos :: (Elemento -> Personaje -> Personaje) -> Personaje -> [Elemento] -> Personaje
usarElementos funcion personaje elementos = foldl afectar personaje (map funcion elementos)

afectar personaje funcion = funcion personaje

-- Punto 5
f x y z
    | y 0 == z = map (fst.x z)
    | otherwise = map (snd.x (y 0))

f :: (Eq t1, Num t2) =>
     (t1 -> a1 -> (a2, a2)) -> (t2 -> t1) -> t1 -> [a1] -> [a2]