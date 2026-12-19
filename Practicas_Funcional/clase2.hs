-- Ejemplo de composición
piano :: Midi -> Audio
piano = undefined

bajarTono :: Midi -> Midi
bajarTono = undefined

type Midi = String
type Audio = String

-- Sin composición
pianoMasGrave :: Midi -> Audio
pianoMasGrave midi = piano (bajarTono midi)

-- Con composición
pianoMasGrave' :: Midi -> Audio
pianoMasGrave' = piano . bajarTono
----------------------------------------------------------
-- qué pasa si una función tiene más de un parámetro? ¿cómo se compone?
ajustarTono :: Int -> Midi -> Midi
ajustarTono = undefined

-- Sin composición
pianoAjustable :: Int -> Midi -> Audio
pianoAjustable delta midi = piano (ajustarTono delta midi)

-- Con composición -> solución: uso de aplicación parcial
pianoAjustable' :: Int -> Midi -> Audio
pianoAjustable' delta midi = (piano . ajustarTono delta) midi
-- otra opción
pianoAjustable'' :: Int -> Midi -> Audio
pianoAjustable'' delta = piano . ajustarTono delta

-----------------------------------------------------------

-- Uso del operador ($)
-- Puedo consultar 
    --    > (not . even) 7
    --    True
-- también puedo escribirlo así
    --    > not . even $ 7
    --    True

-- El operador ($) tiene menor precedencia que el operador (.) y sirve para "aplicar" una función a un valor, evitando el uso de paréntesis.