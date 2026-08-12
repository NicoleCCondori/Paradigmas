% jugo(Jugador, Equipo). 
jugo(messi, barcelona). 
jugo(messi, psg). 
jugo(mbappe, psg). 
jugo(mbappe, realMadrid). 
jugo(vinicius, realMadrid).
jugo(bellingham, realMadrid).
jugo(enzo, chelsea). 
jugo(kante, chelsea).
jugo(dibu, astonVilla).
jugo(garnacho, united). jugo(koloMuani, psg). 
jugo(alan, boca). 

% equipo(Club, Liga). 
equipo(barcelona, laLiga).
equipo(psg, ligue1).
equipo(realMadrid, laLiga).
equipo(chelsea, premier).
equipo(astonVilla, premier).
equipo(united, premier).
equipo(boca, lpf).  
% ligas top:
ligaTop(ligue1). 
ligaTop(laLiga). 
ligaTop(premier). 

% contribucion(Jugador, Competicion, Accion). 
contribucion(messi, laLiga, gol(30)).
contribucion(messi, ligue1, asistencia(15, mbappe)).
contribucion(mbappe, ligue1, gol(28)).
contribucion(vinicius, laLiga, asistencia(7, mbappe)).
contribucion(vinicius, laLiga, gol(11)). 
contribucion(bellingham, champions, gol(10)). 
contribucion(vinicius, champions, asistencia(5, bellingham)). 
contribucion(koloMuani, ligue1, asistencia(4, mbappe)).
contribucion(koloMuani, copaDeFrancia, gol(3)). 
contribucion(enzo, premier, asistencia(2, sterling)). 
contribucion(garnacho, premier, gol(7)). 
contribucion(alan, lpf, gol(15)).   

% 1) Desarrollar el predicado seConocen/2, que relaciona a dos jugadores distintos si se cumple que sus equipos juegan (o jugaron) en la misma liga, por lo que se conocen de haberse cruzado en la cancha.

seConocen(Jugador1, Jugador2) :-
    jugoEnLiga(Jugador1, Liga),
    jugoEnLiga(Jugador2, Liga).

jugoEnLiga(Jugador, Liga) :-
    jugo(Jugador, Equipo),
    equipo(Equipo, Liga).

% 2a) destacado/2 para saber si un jugador fue la estrella en una competición. Esto ocurre si es el jugador que más contribuciones totales sumó (sumando la cantidad de todos sus goles y sus asistencias) en esa competición en particular, superando o igualando al resto de los jugadores que participaron en ella. 

destacado(Jugador, Liga) :-
    contribucion(Jugador, Liga, _),
    contribucionesTotales(Jugador, Liga, Contribuciones),
    maximasContribuciones(Liga, Contribuciones).

contribucionesTotales(Jugador, Liga, ContribucionTotal) :-
    findall(Cantidad, contribucionPorLiga(Jugador, Liga, Cantidad), Cantidades),
    sum_list(Cantidades, ContribucionTotal).

% contribucionPorLiga(Jugador, Liga, Cantidad) :-
%     contribucion(Jugador, Liga, gol(Cantidad)).
% contribucionPorLiga(Jugador, Liga, Cantidad) :-
%     contribucion(Jugador, Liga, asistencias(Cantidad, _)).

contribucionPorLiga(Jugador, Liga, Cantidad) :-
    contribucion(Jugador, Liga, Accion),
    cantidad(Accion, Cantidad).

cantidad(gol(Cantidad), Cantidad).
cantidad(asistencias(Cantidad, _), Cantidad).

maximasContribuciones(Liga, Maxima) :-
    forall(contribucionesTotales(_, Liga, ContribucionTotal), Maxima >= ContribucionTotal).


% 2b) Desarrollar el predicado fantasma/1 para descubrir a los estafadores. Un jugador es considerado un fantasma si no registra absolutamente ninguna contribución.

fantasmaRoto(Jugador) :-
    jugo(Jugador, _),
    contribucionesTotales(Jugador, _, 0).
    % Esto daría verdadero si el jugador no tuvo contribuciones en UNA liga, pero no importa si existe alguna otra en la que sí.

fantasma(Jugador) :-
    jugo(Jugador, _),
    not(contribucion(Jugador, _, _)).


% 3a) candidatoBalonDeOro/1. Por decreto real, Mbappé siempre es candidato. Para el resto de los mortales, deben cumplir dos requisitos: haber sido el destacado en al menos una competición y haber jugado en algún equipo que pertenezca a una Liga Top.

candidatoBalonDeOro(mbappe).
candidatoBalonDeOro(Jugador) :-
    destacado(Jugador, _),
    jugadorTop(Jugador).

jugadorTop(Jugador) :-
    jugoEnLiga(Jugador, Liga),
    ligaTop(Liga).

% 3b)  Saber si un club es clubGalactico/1, lo cual se cumple si todos los jugadores que vistieron la camiseta de ese club a lo largo de su historia resultaron ser candidatos al Balón de Oro.

clubGalactico(Equipo) :-
    jugo(_, Equipo),
    forall(jugo(Jugador, Equipo), candidatoBalonDeOro(Jugador)).


% 4a) Mbappé odia profundamente a Olise, Mastantuono y Kanté, por lo que jamás los llevaría.

odiado(olise).
odiado(mastantuono).
odiado(kante).

% Existen distintos tipos de ofensas por parte de los jugadores:
% Ofensas en un mundial: nos interesa la instancia del torneo y la cantidad de goles que el jugador le marcó a Francia.
% Error garrafal: nos interesa registrar que hubo un error de gol claro en una instancia decisiva.
% Burlas mediáticas: nos interesa registrar los apodos o términos despectivos que el jugador usó públicamente contra Mbappé. 

% ofensa(Jugador, Ofensa) 
% Ofensa: 
% - mundial(Año, Goles)
% - errorGarrafal
% - burlas(["algo", ...])

ofensa(messi, mundial(final, 2)).