import qualified Clase5 as I

data Turista = UnTurista {
    cansancio :: Int,
    stress :: Int,
    viajaSolo :: Bool,
    idiomas :: [String]
} deriving(Eq, Show)

-- Punto 1
ana :: Turista
ana = UnTurista {cansancio = 0, stress= 21, viajaSolo= False, idiomas = ["espaniol"]}
beto = UnTurista 15 15 True ["alemán"]
cathi = UnTurista 15 15 True ["alemán","catalán"]
type Excursion = Turista -> Turista

irALaPlaya :: Excursion
irALaPlaya turista
 |viajaSolo turista = cambiarCansancio (-5) turista
 |otherwise = cambiarCansancio (-1) turista

cambiarCansancio :: Int ->Turista -> Turista
cambiarCansancio delta turista = turista {cansancio = cansancio turista + delta}

apreciarAlgunElementoPaisaje :: String -> Excursion
apreciarAlgunElementoPaisaje elemento turista = cambiarStress (-length elemento) turista

cambiarStress delta turista = turista {stress = stress turista + delta}

salirAHablarUnIdioma :: String -> Excursion
salirAHablarUnIdioma idioma turista = turista {idiomas = idioma : idiomas turista}

caminar :: Int -> Excursion
caminar minutos = cambiarStress (- nivelIntensidad minutos) . cambiarCansancio (nivelIntensidad minutos)
nivelIntensidad minutos = div minutos 4

data Marea = Fuerte | Moderada | Tranquila deriving(Eq, Show)
paseoEnBarco :: Marea -> Excursion
paseoEnBarco Fuerte = cambiarStress 6 . cambiarCansancio 10
paseoEnBarco Moderada = id -- no pasa nada
paseoEnBarco Tranquila = caminar 10 . apreciarAlgunElementoPaisaje "mar" . salirAHablarUnIdioma "alemán"


-- Punto 2 a) Hacer que un TURISTA haga una EXCURSION
hacerExcursion :: Excursion -> Turista -> Turista
hacerExcursion excursion = cambiarStressPorcentual (-10) . excursion

cambiarStressPorcentual porciento turista =  cambiarStress (div (porciento * stress turista) 100) turista
-- hacerExcursion excursion turista = excursion turista
-- hacerExcursion excursion = excursion
-- hacerExcursion = id
-- hacerExcursion = ($)

-- b) definir la función deltaExcursionSegun que a partir de un índice (función que devuelve un nro a partir de un turista), un turista y una excursión determine cuánto varió dicho índice 
deltaExcursionSegun :: (Turista -> Int) -> Turista -> Excursion -> Int
deltaExcursionSegun indice turista excursion = deltaSegun indice (hacerExcursion excursion turista) turista

deltaSegun :: (a -> Int) -> a -> a -> Int
deltaSegun f algo1 algo2 = f algo2 - f algo1

-- c) I.
esEducativa :: Turista -> Excursion -> Bool
esEducativa turista = (>0) . deltaExcursionSegun (length . idiomas) turista
-- II. Conocer las excursiones desestresantes para un turista. Aquellos que reducen al menos 3 unidades de stress al turista
excursionesDesestresantes :: Turista -> [Excursion] -> [Excursion]
excursionesDesestresantes turista excursiones = filter (esDesestresante turista) excursiones

esDesestresante :: Turista -> Excursion -> Bool
esDesestresante turista = (<=3) . deltaExcursionSegun stress turista

-- Punto 3
type Tour = [Excursion]

completo :: Tour 
completo = [caminar 20, apreciarAlgunElementoPaisaje "cascada", caminar 40, irALaPlaya, salirAHablarUnIdioma "melmacquiano"]

ladoB :: Excursion -> Tour
ladoB excursionEleccion = [paseoEnBarco Tranquila, excursionEleccion, caminar 120]

islaVecina :: Marea -> Tour --hacer la excursion que depende del tipo de marea
islaVeciona marea = [paseoEnBarco marea, excursionIsla marea, paseoEnBarco marea]

excursionIsla :: Marea -> Excursion
excursionIsla Fuerte = apreciarAlgunElementoPaisaje "lago"
excursionIsla _ = irALaPlaya

-- Tareas con los tours
--a)
hacerTour :: Turista -> Tour -> Turista
hacerTour turista tour = realizarExcursiones tour . aumentoStress tour

aumentoStress :: Tour -> Turista -> Turista
aumentoStress tour turista = cambiarStress (length tour) turista

realizarExcursiones :: Tour -> Turista -> Turista
realizarExcursiones tour turista = foldl flip (hacerExcursion) turista tour

-- b) Conjunto de tours (Lista de tours -> Lista de excursiones) 
propuestaConvicente :: Turista -> [Tour] -> Bool
propuestaConvicente turista = any (esConvincente turista)

esConvincente :: Turista -> Tour -> Bool
esConvincente turista = any(dejoAcompaniado turista) . excursionesDesestresantes turista

dejaAcompaniado :: Turista -> Excursion -> Bool
dejaAcompaniado turista = not . viajaSolo . flip hacerExcursion turista

-- c) Efectividad de un tour para un turista
efectividad :: Tour -> [Turista] -> Int
efectividad tour turista = sum . map (espiritualidad tour) . filter (flip esConvincente tour)

-- La espiritualidad que recibe un turista es la suma de las pérdidas de stress y cansancio que sufre durante el tour.
espiritualidad :: Tour -> Turista -> Int
espiritualidad tour turista = negate . deltaRutina tour

deltaRutina :: Tour -> Turista -> Int
deltaRutina tour turista = deltaSegun nivelDeRutina (hacerTour turista tour) turista

nivelDeRutina :: Turista -> Int
nivelDeRutina turista = cansancio turista + stress turista

-- 4) a)
playasEternas :: Tour
playasEternas = salidaLocal : repeat irALaPlaya

