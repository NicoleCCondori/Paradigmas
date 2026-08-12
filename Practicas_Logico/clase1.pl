%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Introducción
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

humano(socrates).

mortal(Alguien):-
	humano(Alguien).
mortal(lassie).


% Disyunción
programaEn(nahuel, javascript).
programaEn(juan, haskell).
programaEn(juan, ruby).
programaEn(caro, haskell).
programaEn(caro, scala).
programaEn(caro, javascript).

% Conjunción
colegas(Persona, Colega):-
  programaEn(Persona, Lenguaje),
  programaEn(Colega, Lenguaje),
  Persona \= Colega.
