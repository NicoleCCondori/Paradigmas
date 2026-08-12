% Functores
%% Polimorfism, Cuantificación, Inversibilidad

%% Ejercitación: Los Magios

/* Una antigua sociedad secreta formada por algunos ciudadanos de Springfield quiere que modelemos cómo funciona su cadena de mando y los beneficios que la gente goza.*/

persona(bart).
persona(larry).
persona(otto).
persona(marge).
persona(inesSkinner).

%los magios son functores alMando(nombre, antiguedad), novato(nombre) y elElegido(nombre).
magio(alMando(burns,29)).
magio(novato(smithers)).
magio(alMando(clark,20)).
magio(novato(lenny)).
magio(novato(carl)).
magio(elElegido(homero)).
magio(alMando(skinner, 25)).
magio(alMando(abe,45)).
gozaBeneficio(bart, sillon).
gozaBeneficio(marge, sillon).
gozaBeneficio(homero, sillon).
gozaBeneficio(burns, cumbancha).
gozaBeneficio(smithers, cumbancha).
gozaBeneficio(lenny, estacionamiento).
gozaBeneficio(carl, estacionamiento).
gozaBeneficio(otto, estacionamiento).

%%%%%%%%%%%%%%%%%%%%%% Punto 1 %%%%%%%%%%%%%%%%%%%%%%
% Extender el predicado persona/1 por comprensión para que también sean respuestas los nombres de los magios.

% persona(Persona) :- magio(alMando(Persona, _)).
% persona(Persona) :- magio(novato(Persona)).
% persona(Persona) :- magio(elElegido(Persona)).

persona(Persona) :- 
    magio(Magio),
    nombre(Magio, Persona).

nombre(alMando(Persona, _), Persona).
nombre(novato(Persona), Persona).
nombre(elElegido(Persona), Persona).

%los magios son functores alMando(nombre, antiguedad), novato(nombre) y elElegido(nombre).
magio(alMando(burns,29)). 
magio(novato(smithers)). 
magio(alMando(clark,20)).  
magio(novato(lenny)). 
magio(novato(carl)).  
magio(elElegido(homero)). 
magio(alMando(skinner, 25)).
magio(alMando(abe,45)).

gozaBeneficio(bart, sillon).
gozaBeneficio(marge, sillon).
gozaBeneficio(homero, sillon).
gozaBeneficio(burns, cumbancha).
gozaBeneficio(smithers, cumbancha).
gozaBeneficio(lenny, estacionamiento).
gozaBeneficio(carl, estacionamiento).
gozaBeneficio(otto, estacionamiento).

%%%%%%%%%%%%%%%%%%%%%% Punto 2 %%%%%%%%%%%%%%%%%%%%%%
% Definir masAntiguo/1 que se cumple para el magio al mando con mayor antigüedad que todos los otros. 

masAntiguo(Magio) :-
    magio(Magio),
    antiguedad(Magio, Antiguedad),
    esMayorAntiguedadMagio(Antiguedad).

antiguedad(alMando(_, Antiguedad), Antiguedad).

esMayorAntiguedadMagio(Antiguedad) :-
    forall((magio(Magio),antiguedad(Magio, Otra)), Otra =< Antiguedad).

%%%%%%%%%%%%%%%%%%%%%% Punto 3 %%%%%%%%%%%%%%%%%%%%%%
% Definir puedeDarOrdenes/2 que relaciona a una persona con otra si la primera le puede dar órdenes a la segunda…
% a) Los magios al mando pueden dar órdenes a un magio novato, o a otro magio al mando de menor antigüedad que él.
% b) El Elegido puede dar órdenes a todos los magios.
% c) Ines Skinner puede darle órdenes a Skinner.

puedeDarOrdenes(Amo, Esclavo) :-
    magio(UnMagio),
    magio(OtroMagio),
    nombre(UnMagio, Amo),
    nombre(OtroMagio, Esclavo),
    masAntiguoQue(UnMagio, OtroMagio).

puedeDarOrdenes(Amo, Esclavo) :-
    magio(alMando(Amo, _)),
    magio(novato(Esclavo)).

puedeDarOrdenes(Amo, Esclavo) :-
    magio(elElegido(Amo)),
    magio(Otro),
    nombre(Otro, Esclavo).

puedeDarOrdenes(inesSkinner, skinner).



masAntiguoQue(UnMagio, OtroMagio) :-
    antiguedad(UnMagio, Antiguedad1),
    antiguedad(OtroMagio, Antiguedad2),
    Antiguedad1 < Antiguedad2.