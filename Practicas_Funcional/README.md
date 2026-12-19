# Conceptos importantes
-  Declaratividad
-  Expresividad
-  Abstracción 

## Temas Centrales
- Tipado
- Inmutabilidad
- Composición
- Aplicación Parcial
- Orden Superior
 
Podemos ver que las Funciones de Haskell son como las funciones de matemáticas, ya que reciben un valor de entrada y devuelven un valor de salida.
```
f x = x * 2     <-->     f(x) = x * 2
```

Ejecutar con ghci claseN.hs y para cerrar :q
## Clase 1
### Transparencia Referencial 
- Sin EFECTO (Puedo reemplazar su invocación por su resultado) 
- Independientes (Solo depende de los parametros que recibe y de ninguna otra cosa externa) 
- Determinísticos(Ante la misma entrada siempre te da el mismo resultado. Contraejemplo: random)

### Tipos de funciones
Le dice el tipo que tiene una función. Ejemplo
doble :: Int -> Int
- Booleano | Numero | String | Función(x->y)

### Pattern Matching
Permite declarar lo que queremos obtener para cada forma admisible.
    La función tiene un único tipo:
```haskell
f :: Int -> String
f 1 = "recibí 1"
f 0 = "recibí 0"
```
Variable ANÓNIMA --> _
```haskell
f _ = "recibí otra cosa" 
```  
Nota: Importa el orden de los casos

### Función Parcial
acotar/ restringiendo mi dominio
```haskell
diaDeSemana :: Int -> String
diaDeSemana 1 = "Lunes"
...
diaDeSemana 7 = "Domingo"
```

### Guardas
Las condiciones se evaluan en orden
```
f x
 |Condición booleana con x  = retorna
 |otherwise = retorna 
```
uso **otherwise** cuando no se cumple ninguna de las condiciones anteriores(opcional)
> [!WARNING]
> Cuidado con las guardas innecesarias como:
```haskell
f x
 | x > 0 = True
 | otherwise =  False
```
quedaría:
```haskell
f x = x > 0
```
## Clase 2 - Composición y aplicación parcial
### Alias de tipos
Se declara un alias para aportar semántica (más expresividad)
```haskell
type Edad = Int

esMayor:: Edad -> Bool
esMayor edad = edad >= 18
```
### Aplicación parcial
Es aplicar una función con menos parámetros de los que espera.
- Al aplicar parcialmente una función de N parámetros con M valores, obtenemos otra función de N - M parámetros. 0 < M < N 
- Los parámetros se aplican en el orden en el que la función original los espera.
```
si tengo:
conjuncion:: Bool -> Bool -> Bool
consulto:
:t conjuncion True
respuesta:
conjuncion True:: Bool -> Bool
```
### Composición
Se lo puede ver como una función compuesta (g·f)(x) = g(f(x))
Mejor explicarlo con un ejemplo:
Partida:
```haskell
notaSuficiente :: Number -> Bool
nombreIncrementado :: String -> Number
```
Sin composición (**aplicación** de funciones donde se van obteniendo valores):
```haskell
estaAprobado :: String -> Bool
estaAprobado alumno = notaSuficiente (nombreIncrementado alumno)
-- otra opción
estaAprobado alumno = notaSuficiente $ nombreIncrementado alumno
-- El operador ($) sirve para aplicar
-- dato: ($) tiene menor precendencia que el operador (.)
```
Con composición (**combinación de funciones**):
``` haskell
estaAprobado :: String -> Bool
estaAprobado = notaSuficiente . nombreIncrementado
-- otra opcion
estaAprobado alumno :: String -> Bool
estaAprobado alumno = (notaSuficiente . nombreIncrementado) alumno
```
> [!TIP]
> El `=` establece una equivalencia para que el motor de Haskell pueda hacer reemplazos. Es decir que,  estaAprobado es **equivalente** a la composición de las funciones notaSuficiente y nombreIncrementado

## Clase 3 - Tipos compuestos
### Data: Definiendo nuestros propios tipos
Explicación en clase3.hs
```
data TipoDeDato = Constructor{
    valor :: Tipo
}

valorTipoData :: TipoDeDato

-- tener en cuenta que el constructor es una función y que sólo los constructores se pueden usar para pattern matching
```
### Tuplas
Explicación en clase3.hs
Funciones de acceso
```
fst(x,_) = x
snd(_,y) = y
```
vs
| Datas | Tuplas |
| :---: | :--- |
| Tipos propios | Tipos predefinidos |
| Mayor expresividad | Se pierde la semántica de lo que representa  |
| Incluye azúcares sintácticos/ record syntax para facilitar su uso | Sólo hay funciones predefinidas para tuplas de 2 componentes |
| Herramienta ideal para modelar datos de dominio | Puedo servir para salir del paso|

Quiero extenderme un poco con el término de **azúcar sintáctico** o **record syntax** `{}` del data: 
``` haskell
data Estudiante = UnEstudiante {
    nombre :: String,
    legajo :: String,
    nota :: Int
}
```
Por debajo, Haskell traduce ese bloque en dos cosas por separado:
``` haskell
-- 1ro: Crea el tipo de dato (Posicional, con orden fijo: nombre, legajo, nota)
data Estudiante = UnEstudiante String String Int

-- 2do: Crea una función de acceso por cada campo usando su posición - Funciones GRATIS
nombre :: Estudiante -> String
nombre (UnEstudiante x _ _) = x
```
Por eso, si definimos un estudiante:
``` haskell
juanita :: Estudiante
juanita = UnEstudiante "Juana" "123456-7" 8
```
Al consultar en la consola `> nombre juanita`, aplica esa función generada automáticamente y nos devuelve `"Juana"`.

## Clase 4 - Orden Superior
### Expresiones lambda
Es una función sin nombre que se crea en el momento, cuando no vale la pena declararla arriba con nombre propio porque la vas a usar una sola vez.
``` haskell
data Persona = Persona{
    nombre :: String
    edad :: Int
} deriving (show, eq)
-- Con lambda
adolescente :: Persona -> Bool
adolescente :: (\anio -> anio >= 12 && anio <=18) . edad
-- Sin lambda 
adolescente' :: Persona -> Bool
adolescente' persona = edad persona >=12 && edad persona <=18
```
### Currificación
En Haskell, todas las funciones sólo esperan un **único** parámetro y devuelve un resultado final o otra función.
``` haskell
sumar:: Int -> Int -> Int
-- haskell lo entiende así:
sumar:: Int -> (Int -> Int)
```
### Funciones de orden superior
Tener en claro que las **funciones** son valores y que se puede:
- Pasar por parámetro a otras funciones
- Retornar

Las funciones que reciben y/o retornan funciones son de **orden superior**
Ahora sí, funciones de orden superior:
- Aplicación `($)`  `f x = f x`
    `($) :: (a -> b) -> a -> b`
- Composición `(.)` `f g x = f(g x)`
    `(.) :: (b -> c) -> (a -> b) -> a -> c`
- Flip `flip` `f x y = f y x`
    `flip :: (a -> b -> c) -> b -> a -> c`

Operaciones sobre listas
- Agregación `(:) :: a -> [a] -> [a]` - la `a` seria la cabeza y `[a]` la cola
- Longitud `length :: [a] -> Int`
- Consultar si se encuentra en la lista `elem :: Eq a => a -> [a] -> Bool`

Funciones de orden superior para listas
- `all :: (a -> Bool) -> [a] -> Bool`
- `any :: (a -> Bool) -> [a] -> Bool`
- `map :: (a -> b) -> [a] -> [b]`
- `filter :: (a -> Bool) -> [a] -> [a]`
- `foldl :: (a -> b -> a) -> a -> [b] -> a`
- `foldr :: (b -> a -> a) -> a -> [b] -> a`
  ```haskell
    foldr f valor [] = valor
    foldr f valor (x:xs) = f x (foldr f valor xs)
  ```
## Clase 5 - Ejercitación
## Clase 6 - Estrategías de evaluación y listas infinitas
### Estrategías de evaluación
Existen distintas estrategias con mismo resultado gracias a que son operaciones con "transparencia referencial"
  - De adentro hacia afuera --> Evaluación ansiosa (eager)
  - De afuera hacia adentro -->  Evaluación perezosa (lazy) --> Ventaja
        Se posterga resolver un parámetro hasta que realmente sea necesario usarlo
### Listas infinitas
No se lleva bien con la familia fold