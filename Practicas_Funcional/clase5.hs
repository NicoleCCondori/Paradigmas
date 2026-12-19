module Library where

-- Tipos
type Salario = Registro

data Rubro = Docente | Tecnologia | Otro deriving (Show)

data Persona = UnaPersona {
    nombrePersona :: String,
    rubroPersona :: Rubro,
    historialSalarios :: [Salario]
} deriving (Show)

data Registro = UnRegistro {
    periodoRegistro :: Periodo,
    montoRegistro :: Number
} deriving (Show)

data Periodo = UnPeriodo {
    mesPeriodo :: Number,
    anioPeriodo :: Number
} deriving (Eq, Show)

-- Datos
periodoEne2023 :: Periodo
periodoEne2023 = UnPeriodo 1 2023

periodoEne2024 :: Periodo
periodoEne2024 = UnPeriodo 1 2024

ipcs :: [Registro]
ipcs = [UnRegistro periodoEne2023 1.0, UnRegistro periodoEne2024 1.5]

bigMac :: [Registro]
bigMac = [UnRegistro periodoEne2023 1500, UnRegistro periodoEne2024 3000]

-- Punto 1:
personasDeRubro :: Rubro -> [Persona] -> [Persona]
personasDeRubro rubro = filter ((== rubro) . rubroPersona)

cantidadDePersonasDeRubro :: Rubro -> [Persona] -> Number
cantidadDePersonasDeRubro rubro = length . personasDeRubro rubro

-- Punto 2:
sueldoPromedioDelRubroEn :: Rubro -> Periodo -> [Persona] -> Number
sueldoPromedioDelRubroEn rubro periodo = promedioDeSueldos . sueldosDelRubroEn rubro periodo
--                                     = ([Number] -> Number) . ([Persona] -> [Number])  uso Aplicacion Parcial en sueldosDelRubroEn, es decir uso solo los parametros rubro y periodo para que me quedé una función y la pueda usar en la COMPOSICION
--     sueldoPromedioDelRubroEn        = ([Persona] -> Number)

promedioDeSueldos :: [Number] -> Number
promedioDeSueldos sueldos = sum sueldos / length sueldos

sueldosDelRubroEn :: Rubro -> Periodo -> [Persona] -> [Number]
sueldosDelRubroEn rubro periodo = map (sueldoDePersonaEn periodo) . personasDeRubro rubro

sueldoDePersonaEn :: Periodo -> Persona -> Number
sueldoDePersonaEn periodo = montoEnPeriodo periodo . historialSalarios

-- Funciones Auxiliares:

montoEnPeriodo :: Periodo -> [Registro] -> Number
montoEnPeriodo periodo = montoRegistro . head . filter ((== periodo) . periodoRegistro)

precioBigMacEnPeriodo :: Periodo -> Number
precioBigMacEnPeriodo periodo = montoEnPeriodo periodo bigMac

-- Punto 3 y 4:
poderAdquisitivo :: (Periodo -> a -> Number) -> (Periodo -> Number) -> Periodo -> a -> Number
poderAdquisitivo obtenerValor obtenerPrecio periodo x = obtenerValor periodo x / obtenerPrecio periodo

bigMacsQuePuedeComprar :: Periodo -> Persona -> Number
bigMacsQuePuedeComprar = poderAdquisitivo sueldoEn precioBigMacEn

bigMacsPromedioDeRubroEn :: Rubro -> Periodo -> [Persona] -> Number
bigMacsPromedioDeRubroEn rubro periodo = poderAdquisitivo (sueldoPromedioDeRubroEn rubro) precioBigMacEn periodo

-- Punto 5:
algunaPuedeComprarUnaBigMac :: Rubro -> Periodo -> [Persona] -> Bool
algunaPuedeComprarUnaBigMac rubro periodo = any ((>= 1) . bigMacsQuePuedeComprar periodo) . personasDeRubro rubro

-- Punto 6:
mayorSueldoDelRubroEn :: Rubro -> Periodo -> [Persona] -> Number
mayorSueldoDelRubroEn rubro periodo = foldr1 max . sueldosDelRubroEn rubro periodo