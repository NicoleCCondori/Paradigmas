% Monopológico

%progreso(jugador, casilla, dinero)
progreso(ana, 0, 0).
progreso(beto, 24, 10).
progreso(cari, 31, 3100).
progreso(dani, 38, 50).

ganasDeJugar(ana, 0.6).
ganasDeJugar(beto, 0.8).

ganasDeJugar(Jugador, 0.4) :-
    progreso(Jugador, Posicion, _),
    Posicion > 25.

% Punto 1 - Consultas
% ¿En qué casilla está Dani?
%       ?- progreso(dani, Casilla, _).
% ¿Hay alguien en la casilla 31?
%       ?- progreso(_, 31, _).
% ¿Las ganas de jugar de Ana es 0.7?
%       ?- ganasDeJugar(ana, 0.7).
% ¿Quienes tienen 0.4 de ganas de jugar?
%       ?- ganasDeJugar(Alguien, 0.4).
% ¿Cuáles son las ganas de jugar de Pepita?
%       ?- ganasDeJugar(pepita, Ganas).

% Responder brevemente: ¿Qué diferencias hay entre una función y un predicado?. Mencionar por lo menos 2.
% Una función devuelve un resultado, es operacional
% Un predicado puede ser un hecho o regla, que describen relaciones o condiciones

% Punto 2 - Resolver analizando que 3 mejoras puedo hacer
% 1. Si dos jugadores están empatados, osea si tienen la misma cantidad de dinero. Un jugador no puede estar empatado con sí mismo.
estanEmpatados(Jugador1, Jugador2):-
    progreso(Jugador1, _, Dinero1),
    progreso(Jugador2, _, Dinero2),
    Dinero1 is Dinero2,
    Jugador1 \= Jugador2.

% Puedo mejorarlo aplicando igualdad: 
estanEmpatados(Jugador1, Jugador2):-
    progreso(Jugador1, _, Dinero),
    progreso(Jugador2, _, Dinero),
    Jugador1 \= Jugador2.

% 2. Si un jugador tiene ventaja sobre otro, osea que tiene máyor o igual cantidad de dinero.
tieneVentaja(Ventajoso, Jugador):-
    progreso(Ventajoso, _, DineroSuperior),
    progreso(Jugador, _, DineroInferior),
    DineroSuperior >= DineroInferior.

% 3. Quien va mejor, que es un jugador que tiene ventaja sobre todos los jugadores. Puede haber más de un jugador que vaya mejor.
vaMejor(Jugador):-
    progreso(Jugador, _, _),
    findall(OtroJugador, progreso(OtroJugador,_, _), Jugadores),
    forall(
        member(JugadorNoVentajoso, Jugadores),
    tieneVentaja(Jugador, JugadorNoVentajoso)
    ).
% Puedo mejorarlo aplicando solo forall:
vaMejor(Jugador):-
    progreso(Jugador, _, _),
    forall(progreso(OtroJugador, _,_), tieneVentaja(Jugador, OtroJugador)).

% 4. Todos los jugadores que están motivados. Un jugador está motivado cuando va mejor o si todos los jugador sobre los que tiene ventaja tienen pocas ganas de jugar (menos de 0.5).
estaMotivado(Jugador):-
    progreso(Jugador, _, _),
    vaMejor(Jugador).

estaMotivado(Jugador):-
    progreso(Jugador, _, _),
    forall(
        tieneVentaja(Jugador, JugadorNoVentajoso),
        (ganasDeJugar(JugadorNoVentajoso, Ganas), Ganas < 0.5)
    ).
% Puedo mejorarlo aplicando abstraccion:
estaMotivado(Jugador):-
    progreso(Jugador, _, _),
    forall(
        tieneVentaja(Jugador, JugadorNoVentajoso),
        pocasGanasDeJugar(JugadorNoVentajoso)
    ).
pocasGanasDeJugar(JugadorNoVentajoso):-
    ganasDeJugar(JugadorNoVentajoso, Ganas),
    Ganas < 0.5.


% Punto 3 - 1) Agregar hechos
% a. Ana tiene la propiedad “casaRio”. Beto tiene las propiedades “barWollok” y “restoCool”. Cari tiene la propiedad “deptoFamiliar”. Dani también tiene la propiedad “deptoFamiliar”, porque la comparte con Cari. Dani tiene otras dos propiedades más, una en Jujuy y otra en Mendoza, se llaman "casaJujuy" y "casaMendoza"
%b. casaRio está en la provincia de Buenos Aires; barWollok y restoCool están en Córdoba. deptoFamiliar está en Buenos Aires. No tiene sentido que una casa esté en dos provincias a la vez.
%c. La propiedad hotelProlog está en Córdoba y casaDeHaskelicia está en Santa Fe, pero ningún jugador las posee aún.

% propiedad(jugador, propiedad).
propiedad(ana, casaRio).
propiedad(beto, barWollok).
propiedad(beto, restoCool).
propiedad(cari, deptoFamiliar).
propiedad(dani, deptoFamiliar).
propiedad(dani, casaJujuy).
propiedad(dani, casaMendoza).

% ubicacion(propiedad, provincia). --> asi puedo modelar propiedades sin dueño
ubicacion(casaRio, buenosAires).
ubicacion(barWollok, cordoba).
ubicacion(restoCool, cordoba).
ubicacion(deptoFamiliar, buenosAires).
ubicacion(casaJujuy, jujuy).
ubicacion(casaMendoza, mendoza).
ubicacion(hotelProlog, cordoba).
ubicacion(casaDeHaskelicia, santaFe).

% Punto 3 - 2) Desarrollar predicados. Deben ser inversibles y justificar
% a. Jugadores provinciales: Relaciona un jugador con una provincia, de manera tal que todas sus propiedades están en dicha provincia.
jugador(Jugador):-
    propiedad(Jugador, _).

jugadorProvincial(Jugador, Provincia):-
    jugador(Jugador),
    ubicacion(_, Provincia),
    forall(propiedad(Jugador, Propiedad), ubicacion(Propiedad, Provincia)).

% b. Provincia completa. Relaciona una provincia con un jugador cuando dicho jugador posee a todas las propiedades de la provincia.
provinciaCompleta(Provincia, Jugador):-
    jugador(Jugador),
    ubicacion(_, Provincia),
    forall(ubicacion(Propiedad, Provincia), propiedad(Jugador, Propiedad)).

% Punto 3 - 3) Analizar
% Saber quien es el ganador del juego, que es quien cumplió todos sus objetivos.
% Expansionista, se cumple cuando el jugador tiene más de una cierta cantidad de propiedades.
% Coleccionista, se cumple cuando un jugador logra tener todas las propiedades de una provincia.

gana(Jugador) : -
    progreso(Jugador, _, _) ,
    forall(tieneObjetivoExpansionista(Jugador,ObjetivoExpansionista),
            cumpleExpansionista(Jugador,ObjetivoExpansionista)
    ).
gana(Jugador) : -
    progreso(Jugador, _, _) ,
    forall(tieneObjetivoColeccionista(Jugador,ObjetivoColeccionista),
           cumpleColeccionista(Jugador,ObjetivoColeccionista)
    ).

%  Ana tiene el objetivo de expansionista por 5 propiedades.
%  Beto tiene dos objetivos, uno ser coleccionista de Buenos Aires y de coleccionista de Córdoba.
% Dani tiene también dos objetivos, uno ser coleccionista de Buenos Aires y otro ser expansionista por 3 propiedades.

% a. Parecia andar ya que para Ana y Beto funcionaba correctamente, pero para Dani empezó a fallar. ¿Por qué?
% No aplica el polimorfismo. Hace disyuncion cuando deberia ser conjuncion
tieneObjetivo(ana, expansionista(5)).
tieneObjetivo(beto, coleccionista(buenosAires)).
tieneObjetivo(beto, coleccionista(cordoba)).
tieneObjetivo(dani, coleccionista(buenosAires)).
tieneObjetivo(dani, expansionista(3)).

gana(Jugador):-
    progreso(Jugador, _, _),
    forall(tieneObjetivo(Jugador, Objetivo), cumpleObjetivo(Jugador, Objetivo)).

cumpleObjetivo(Jugador, expansionista(CantProp)):-
    findall(Propiedad, propiedad(Jugador, Propiedad), Propiedades).
    length(Propiedades, CantidadJugadorProp),
    CantidadJugadorProp > CantProp.
cumpleObjetivo(Jugador, coleccionista(Provincia)):-
    provinciaCompleta(Provincia, Jugador).    
% b.  Además, hay otro requerimiento: crear un nuevo tipo de objetivo, que tenga en cuenta el dinero obtenido por el jugador y que incluya dos valores adicionales. Se debe permitir que cualquier jugador combine este nuevo tipo de objetivo con los anteriores. Por ejemplo: Cari tiene el objetivo de ser coleccionista de Buenos Aires y uno inventado de 3 y 97. Implementar una solución que arregle los problemas anteriores y contemple el nuevo caso.

tieneObjetivo(cari, coleccionista(bsas)).
tieneObjetivo(cari, dinero(3,97)).

% c. ¿Qué concepto permite, para quien lee el código, entender el objetivo inventado sin tener una consigna que lo explique? Justificar brevemente
% Expresividad 

% d. ¿Qué concepto/s del paradigma lógico permitieron que agregar un nuevo tipo de objetivo, como el inventado o eventualmente otro, sea relativamente sencillo? Justificar brevemente
% Polimorfismo