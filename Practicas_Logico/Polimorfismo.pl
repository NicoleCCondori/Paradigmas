% Functor
practica(ana, natacion(pecho, 1200,1)).

% si quiero cnsultar algo del functor debo hacer un predicado
natacion(Nadador):-
    practica(Nadador, natacion(_,_,_)).

% Uso del Polimorfismo
buenDeportista(Deportista):-
    practica(Deportista, Practica),
    buenaPractica(Practica).  %aca el tipo de deporte no importa

% buenaPractica se encarga del tipo de deporte 
buenaPractica(natacion(_, Metros, _)):- Metros > 1000.
buenaPractica(futbol(_, Goles, Expulsiones)):-
    Calculo is Goles - Expulsiones,
    Calculo > 5.
buenaPractica(rugby(wing, _)).
buenaPractica(rugby(pilar, _)).

%==========================================================
%Functor
magio(alMando(burns,29)).
magio(novato(smithers)).
magio(alMando(clark,20)).
magio(novato(lenny)).
magio(novato(carl)).
magio(elElegido(homero)).
magio(alMando(skinner, 25)).
magio(alMando(abe,45)).

% Polimorfismo
nombre(Persona):-
    magio(FunctorDeMagio),
    sacarNombreDel(FunctorDeMagio, Persona).
sacarNombreDel(alMando(Persona, _), Persona).
sacarNombreDel(novato(Persona), Persona).
sacarNombreDel(elElegido(Persona), Persona).

% masAntiguo/1
masAntiguo(Magio):-
    magio(FunctorMagio),
    antiguedad(FunctorMagio, Antiguedad),
    esMayorAntiguedadMagio(Antiguedad).
antiguedad(alMando(_, Antiguedad), Antiguedad).

esMayorAntiguedadMagio(Antiguedad):-
    forall((magio(Magio), antiguedad(Magio, OtraAnt)), Otra =< Antiguedad).

% puedeDarOrdenes/2
puedeDarOrdenes(Amo, Esclavo):-
    magio(UnMagio),
    magio(OtroMagio),
    sacarNombreDel(UnMagio, Amo),
    sacarNombreDel(OtroMagio, Esclavo),
    masAntiguoQue(UnMagio, OtroMagio).
masAntiguoQue(UnMagio, OtroMagio):-
    antiguedad(UnMagio, Antiguedad),
    antiguedad(OtroMagio, OtraAntiguedad),
    Antiguedad < OtraAntiguedad.

%% elElegido da ordenes a todos
puedeDarOrdenes(Amo, Esclavo):-
    magio(elElegido(Amo)),
    magio(Otro),
    sacarNombreDel(Otro, Esclavo).
