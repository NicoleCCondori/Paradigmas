type Barrio = String
type Mail = String
type Requisito = Depto -> Bool
type Busqueda = [Requisito]

data Depto = Depto { 
  ambientes :: Number,
  superficie :: Number,
  precio :: Number,
  barrio :: Barrio
} deriving (Show, Eq)

data Persona = Persona {
    mail :: Mail,
    busquedas :: [Busqueda]
}

ordenarSegun _ [] = []
ordenarSegun criterio (x:xs) =
  (ordenarSegun criterio . filter (not . criterio x)) xs ++
  [x] ++
  (ordenarSegun criterio . filter (criterio x)) xs

between cotaInferior cotaSuperior valor =
  valor <= cotaSuperior && valor >= cotaInferior

deptosDeEjemplo = [
  Depto 3 80 7500 "Palermo", 
  Depto 1 45 3500 "Villa Urquiza", 
  Depto 2 50 5000 "Palermo", 
  Depto 1 45 5500 "Recoleta"]

-- 1
mayor f x y = f x > f y
menor f x y = f x < f y

-- ordenarSegun (menor length) ["hola", "chau", "que", "alfredo sanzo"]
-- ordenarSegun (mayor length) ["hola", "chau", "que", "alfredo sanzo"]

-- 2
ubicadoEn:: [Barrio] -> Requisito
-- ubicadoEn barrios = (\depto -> elem (barrio depto) barrios)
-- ubicadoEn barrios = flip elem barrios . barrio
ubicadoEn barrios = (`elem` barrios) . barrio

-- getBarrio = barrio --> CFD = :(

cumpleRango :: (Depto -> Number) -> Number -> Number -> Requisito
cumpleRango f cotaInferior cotaSuperior = between cotaInferior cotaSuperior . f

-- 3
cumpleBusqueda :: Busqueda -> Depto -> Bool
-- cumpleBusqueda busqueda depto = all (\requisito -> requisito depto) busqueda
cumpleBusqueda busqueda depto = all (cumpleRequisito depto) busqueda

cumpleRequisito :: Depto -> Requisito -> Bool
cumpleRequisito depto requisito = requisito depto 


buscar :: Busqueda -> (Depto -> Depto -> Bool) -> [Depto] -> [Depto]
buscar busqueda criterio = ordenarSegun criterio . filter (cumpleBusqueda busqueda)

-- consulta ejemplo:
-- > buscar [ubicadoEn ["Palermo", "Villa Urquiza"], cumpleRango ambientes 2 3] (menor precio) deptosDeEjemplo