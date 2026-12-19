-- Punto 1 a) y b)
data Catedra = CatedraActiva {
    nombre :: String,
    filosofia :: String,
    profesores :: Int,
    ayudantes :: Int,
    temas :: [String]
}  | CatedraDeBaja {
    nombre :: String,
    filosofia :: String,
    aniosDeBaja :: Int
}

filosofiaDeFreire :: String
filosofiaDeFreire = "El estudio no se mide por el número de páginas leídas en una noche, ni por la cantidad de libros leídos en un semestre. Estudiar no es un acto de consumir ideas, sino de crearlas y recrearlas"
pdep = CatedraActiva{
    nombre = "Paradigmas de programacion",
    filosofia = filosofiaDeFreire,
    profesores = 13,
    ayudantes = 52,
    temas = ["expresividad", "funcional","logico", "objetos", "declaratividad"]
}

-- Punto 2
type Evento = Catedra -> Catedra

ataqueBiologico :: Int -> Evento
ataqueBiologico porcentaje catedra = catedra { profesores = max 0 $ profesores catedra -2,
                                                ayudantes = ayudantes catedra * (1 - porcentaje * 0.01)}

-- lista de letras = String
ataqueIdeologico :: String -> Evento
ataqueIdeologico letras =  borrarLetras letras . borrarTemas

borrarTemas :: Catedra -> Catedra
borrarTemas catedra = catedra {temas = init (temas catedra)}

borrarLetras :: String -> Catedra -> Catedra    
borrarLetras letras catedra = catedra { filosofia = filter (not . flip elem letras) (filosofia catedra)}

refuerzosAyudantisticos :: Int -> Evento
-- refuerzosAyudantisticos' frescos catedra = catedra {ayudantes = ayudantes catedra + frescos}
refuerzosAyudantisticos = modificarAyudantes

modificarAyudantes :: Int -> Catedra -> Catedra
modificarAyudantes frescos catedra = catedra {ayudantes = max 0 . (+ frescos) . ayudantes $ catedra} -- $ debo poner si o si eso ya que ayudantes espera un Int y no una composicion de funciones = funcion

resucitar :: Catedra -> Evento
resucitar catedraBaja = modificarFilosofia (filosofia catedraBaja) . modificarNombre (nombre catedraBaja)

modificarFilosofia :: String -> Evento
modificarFilosofia nuevafilosofia catedra = catedra{filosofia = nuevafilosofia}

modificarNombre :: String -> Evento
modificarNombre nuevonombre catedra = catedra{nombre = nuevonombre}

-- Punto 3
aplicarEvento :: Evento -> Catedra -> Catedra
aplicarEvento evento (CatedraActiva n f p a ts) = evento (CatedraActiva n f p a ts)
aplicarEvento _ catedra = catedra

-- Punto 4 - Verificar si una cátedra puede dar clases en una facultad dada, se cumple:
data Facultad = UnaFacultad {
    turnoCompleto :: Int,
    medioTurno :: Int,
    historial :: [Catedra]
}

puedeDarClase :: Catedra -> Facultad -> Bool
puedeDarClase CatedraDeBaja{} _= False
puedeDarClase catedra facultad = puedeCubrirCursos catedra facultad &&
                                tieneBuenaFilosofia catedra &&
                                cumpleTemas catedra

-- curso se da en un único día y horario (por ejemplo “Sábado mañana”), y que siempre hay que cubrir la estructura completa.
-- Los profesores pueden cubrir los cursos (según los cursos de la estructura de turnos; cada profesor puede cubrir 2 cursos). 
puedeCubrirCursos :: Catedra -> Facultad -> Bool
puedeCubrirCursos catedra facultad = cantidadTurnos facultad <= capacidadTurnos catedra

cantidadTurnos :: Facultad -> Int
cantidadTurnos facultad = medioTurno facultad * 2 + turnoCompleto facultad * 3

capacidadTurnos :: Catedra -> Int
capacidadTurnos catedra = profesores catedra * 2

tieneBuenaFilosofia :: Catedra -> Bool
tieneBuenaFilosofia catedra = length (filosofia catedra) >= 30 && (length . words $ filosofia catedra) >= 10

cumpleTemas :: Catedra -> Bool
--cumpleTemas catedra = length (temas catedra) >= 2
cumpleTemas = (>=2) . length . temas

-- Punto 5
-- Si la cátedra no puede dar más clases luego del evento, se la da de baja.
afectar :: Catedra -> Evento -> Facultad -> Facultad
afectar catedra evento facultad = facultad { historial = nuevaCatedra : nuevoHistorial }
  where 
    nuevoHistorial = filter (/= catedra) $ historial facultad
    nuevaCatedra = darDeBajaSiCorresponde facultad $ aplicarEvento evento catedra

darDeBajaSiCorresponde :: Facultad -> Catedra -> Catedra
darDeBajaSiCorresponde _ catedra@CatedraDeBaja {} = catedra
darDeBajaSiCorresponde facultad catedra 
  | puedeDarClase catedra facultad = catedra
  | otherwise = CatedraDeBaja { nombre = nombre catedra,
    filosofia = filosofia catedra, aniosDeBaja = 0 }

--b. Hacer una función que haga pasar un año a una cátedra.
type Anio = [Evento] -- cada año ocurren una serie de eventos que afectan la/s cátedra/s.
pasarAnio :: Anio -> Catedra -> Facultad -> Facultad
pasarAnio anio catedra facultad = afectar (pasarAnioCalendario catedra) (foldr1 (.) anio) facultad

pasarAnioCalendario :: Catedra -> Catedra
pasarAnioCalendario catedra@CatedraDeBaja { aniosDeBaja = cantidadDeAnios } = 
  catedra { aniosDeBaja = cantidadDeAnios + 1 }

--c.Hacer una función que haga pasar una serie de años dados, con sus eventos, a las cátedras de una facultad.
pasarAnios :: [Anio] -> Facultad -> Facultad
pasarAnios anios facultad =
  foldr pasarAnioFacultad facultad anios

pasarAnioFacultad :: Anio -> Facultad -> Facultad
pasarAnioFacultad anio facultad = foldr (pasarAnio anio) facultad $ historial facultad

--5.a. versión 2 (si interpretamos que lo que se pide es sólo la transformación de la cátedra)
-- Acá nos conviene que el último parámetro sea la cátedra
afectar' :: Facultad -> Evento -> Catedra -> Catedra
afectar' facultad evento catedra
  = darDeBajaSiCorresponde facultad $ aplicarEvento evento catedra

--5.b versión 2
type Anio = [Evento]
pasarAnio' :: Anio -> Facultad -> Catedra -> Catedra
pasarAnio' anio facultad catedra =
  pasarAnioCalendario $ afectar' facultad (foldr1 (.) anio) catedra

pasarAnioCalendario :: Catedra -> Catedra
pasarAnioCalendario catedra@CatedraDeBaja { aniosDeBaja = cantidadDeAnios } = 
  catedra { aniosDeBaja = cantidadDeAnios + 1 }

--5.c. versión 2
pasarAnios' :: [Anio] -> Facultad -> Facultad
pasarAnios' anios facultad =
  foldl pasarAnioFacultad' facultad anios

pasarAnioFacultad' :: Facultad -> Anio -> Facultad
pasarAnioFacultad' facultad anio =
    modificarHistorial facultad $ map (pasarAnio' anio facultad) (historial facultad)

modificarHistorial :: Facultad -> [Catedra] -> Facultad
modificarHistorial facultad nuevoHistorial = facultad { historial = nuevoHistorial }

--6
plisquilmi :: Ord a => a -> (b -> d) -> (c, a -> b) -> [a] -> [d]
plisquilmi a b c = map (b . snd c) . filter (> a)