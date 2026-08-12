herramientasRequeridas(ordenarCuarto, [aspiradora(100), trapeador, plumero]).
herramientasRequeridas(limpiarTecho, [escoba, pala]).
herramientasRequeridas(cortarPasto, [bordedadora]).
herramientasRequeridas(limpiarBanio, [sopapa, trapeador]).
herramientasRequeridas(encerarPisos, [lustradpesora, cera, aspiradora(300)]).

%% Punto 1 - Agregar a la base de conocimiento

% Egon tiene una aspiradora de 200 de potencia.
tiene(egon, aspiradora(200)).
% Egon y Peter tienen un trapeador, Ray y Winston no.
tiene(egon, trapeador).
tiene(peter, trapeador).
% Sólo Winston tiene una varita de neutrones.
tiene(wiston, varitaDeNeutrones).
% Nadie tiene una bordeadora.

%% Punto 2 - 
% Definir un predicado que determine si un integrante satisface la necesidad de UNA herramienta requerida. Esto será cierto si TIENE dicha herramienta,
satisfaceNecesidad(Persona, Herramienta):-
    tiene(Persona, Herramienta).
%teniendo en cuenta que si la herramienta requerida es una aspiradora, el integrante debe tener una con potencia igual o superior a la requerida.
satisfaceNecesidad(Persona, aspiradora(Potencia)):-
    tiene(Persona, aspiradora(PotenciaPersona)),
    between(0, PotenciaPersona, Potencia). %Inversible

% opcion dudosa:
satisfaceNecesidad(Persona, FunctorHerramienta):-
    tiene(Persona, Herramienta),
    obtenerLista(FunctorHerramienta, ListaHerramienta),
    member(Herramienta, ListaHerramienta).
obtenerLista(herramientasRequeridas(_, ListaHerramienta), ListaHerramienta).

% Punto 3 - 
% Queremos saber si una persona puede realizar una tarea, que dependerá de las herramientas que tenga. Sabemos que:
%- Quien tenga una varita de neutrones puede hacer cualquier tarea, independientemente de qué herramientas requiera dicha tarea.
%- Alternativamente alguien puede hacer una tarea si puede satisfacer la necesidad de todas las herramientas requeridas para dicha tarea.
puede(Persona, Tarea):-
    herramientasRequeridas(Tarea, _),
    tiene(Persona, varitaDeNeutrones).
puede(Persona, Tarea):-
    tiene(Persona, _),
    requiereHerramienta(Tarea, _),
    forall(requiereHerramienta(Tarea, Herramienta), satisfaceNecesidad(Persona, Herramienta)).

% sacar elemento por elemento de la lista
requiereHerramienta(Tarea, Herramienta):-
    herramientasRequeridas(Tarea, ListaHerramientas),
    member(Herramienta, ListaHerramientas).

% Punto 4 -
% Nos interesa saber de antemano cuanto se le debería cobrar a un cliente por un pedido (que son las tareas que pide). Para ellos disponemos de la siguiente información en la base de conocimientos:
%- tareaPedida/3: relaciona al cliente, con la tarea pedida y la cantidad de metros cuadrados sobre los cuales hay que realizar esa tarea.
% - precio/2: relaciona una tarea con el precio por metro cuadrado que se cobraría al cliente.

tareaPedida(Cliente, TareaPedida, MetrosCuadrados).
precio(Tarea, Precio).

% Entonces lo que se le cobraría al cliente sería la suma del valor a cobrar por cada tarea, multiplicando el precio por los metros cuadrados de la tarea.
precioACobrar(Cliente, PrecioACobrar):-
    %agarro la tarea pedidas del cliente
    tareaPedida(Cliente,_,_),
    %pongo todo en una lista precioTarea * metrosCuadrados
    findall(Precio, calcularPrecioPorTarea(Cliente, Precio), PrecioTareas),
    % sum_list -> precio_final
    sum_list(PrecioTareas, PrecioACobrar).

calcularPrecioPorTarea(Cliente, Precio):-
    tareaPedida(Cliente, Tarea, MetrosCuadrados),
    precio(Tarea, PrecioPorTarea),
    Precio is PrecioPorTarea * MetrosCuadrados.


% Punto 5 -
% Finalmente necesitamos saber quiénes aceptarían el pedido de un cliente. 
% Un integrante acepta el pedido cuando puede realizar todas las tareas del pedido y además está dispuesto a aceptarlo.
% Sabemos que Ray sólo acepta pedidos que no incluyan limpiar techos, Winston sólo acepta pedidos que paguen más de $500, Egon está dispuesto a aceptar pedidos que no tengan tareas complejas y Peter está dispuesto a aceptar cualquier pedido.
% Decimos que una tarea es compleja si requiere más de dos herramientas. Además la limpieza de techos siempre es compleja.

aceptarPedido(Trabajador, Cliente):-
    puedeHacerPedido(Trabajador, Cliente),
    dispuestoHacerlo(Trabajador, Cliente).

puedeHacerPedido(Trabajador, Cliente):-
    tareaPedida(Cliente, _, _),
    tiene(Trabajador, _),
    forall(tareaPedida(Cliente, Tarea, _), puede(Trabajador, Tarea)).

dispuestoHacerlo(ray, Cliente):-
    not(tareaPedida(Cliente, limpiarTecho, _)).

dispuestoHacerlo(winston, Cliente):-
    precioACobrar(Cliente, PrecioACobrar),
    PrecioACobrar >= 500.

dispuestoHacerlo(peter, _).

dispuestoHacerlo(egon, Cliente):-
    not((tareaPedida(Cliente, Tarea, _), tareaCompleja(Tarea))).

tareaCompleja(Tarea):-
    herramientasRequeridas(Tarea, Herramientas),
    length(Herramientas, Cantidad),
    Cantidad > 2.

tareaCompleja(limpiarTecho).

% 6. Necesitamos agregar la posibilidad de tener herramientas reemplazables, que incluyan 2 herramientas de las que pueden tener los integrantes como alternativas, para que puedan usarse como un requerimiento para poder llevar a cabo una tarea.

%a. Mostrar cómo modelarías este nuevo tipo de información modificando el hecho de herramientasRequeridas/2 para que ordenar un cuarto pueda realizarse tanto con una aspiradora de 100 de potencia como con una escoba, además del trapeador y el plumero que ya eran necesarios.
herramientasRequeridas(ordenarCuarto, [ [escoba, aspiradora(100)] , trapeador, plumero]).

%b. Realizar los cambios/agregados necesarios a los predicados definidos en los puntos anteriores para que se soporten estos nuevos requerimientos de herramientas para poder llevar a cabo una tarea, teniendo en cuenta que para las herramientas reemplazables alcanza con que el integrante satisfaga la necesidad de alguna de las herramientas indicadas para cumplir dicho requerimiento.
satisfaceNecesidad(Persona, ListaRemplazables):-
    member(Herramienta, ListaRemplazable),
    satisfaceNecesidad(Persona, Herramienta).
%c. Explicar a qué se debe que esto sea difícil o fácil de incorporar.
% Cada vez que aparezca una nueva herramienta remplazable, bastará sólo con agregarla a la lista de herramientas remplazables, y no deberá modificarse el resto de la solución.