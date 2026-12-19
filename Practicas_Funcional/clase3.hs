-- Data Estudiante

data Estudiante = UnEstudiante {
    nombre :: String,
    legajo :: String,
    nota :: Int
  } deriving (Show, Eq)

-- valores de tipo Estudiante
juanita :: Estudiante
juanita = UnEstudiante "Juana" "123456-7" 8

pepito :: Estudiante
pepito = UnEstudiante {
    legajo = "98765-0",
    nombre = "Pepe",
    nota = 6
}

-- Data nos da FUNCIONES GRATIS
-- Por ejemplo, podemos acceder a los campos de un Estudiante con las funciones generadas automáticamente:
-- nombre juanita
-- "Juana"
-- legajo juanita
-- "123456-7"
-- nota juanita
-- 8

aprobo :: Estudiante -> Bool
aprobo estudiante = nota estudiante >= 6

-- Pattern matching sobre data (los constructores son funciones)
-- > :t UnEstudiante
-- UnEstudiante :: String -> String -> Int -> Estudiante
legajoYNombre :: Estudiante -> String
legajoYNombre (UnEstudiante legajo nombre _) = legajo ++ " " ++ nombre

--------- Caso con y sin pattern matching -----------
-- Situación: Saber si un estudiante le fue mejor que a otro en base a la nota

-- Con pattern matching
leFueMejor (UnEstudiante _ _ mejorNota) (UnEstudiante _ _ otraNota) = mejorNota > otraNota

-- Sin pattern matching (Permite desentenderse de la estructura interna de la data)
leFueMejor' estudianteConMejorNota otroEstudiante = nota estudianteConMejorNota > nota otroEstudiante

--------- Cambiar la nota de un estudiante -----------
cambiarNota :: Int -> Estudiante -> Estudiante
cambiarNota nuevaNota (UnEstudiante nombre legajo _) = UnEstudiante nombre legajo nuevaNota
--  > nota (cambiarNota 10 juanita)
--    10

-- si no se puede cambiar nada
subirNota :: Estudiante -> Estudiante
subirNota estudiante = cambiarNota (nota estudiante + 1) estudiante
--  > nota (subirNota (subirNota juanita))
--    10


------------------------ Tupla -------------------------------------
truncar :: Int -> String -> (String, Int)
truncar cantidadCaracteres palabra = (take cantidadCaracteres palabra, length palabra - cantidadCaracteres)
-- > truncar 7 "paradigmas"
-- ("paradig", 3)