# Temas
- Modelado con tipos algebraicos
- Composición de funciones
- Uso de map
- Uso de filter
- Uso de fold
- Evitar repetición de lógica
- Resolución declarativa de problemas

En los últimos años, la evolución de los salarios en Argentina ha estado fuertemente condicionada por el aumento sostenido del nivel general de los precios. Según datos del Instituto Nacional de Estadística y Censos (INDEC), el Índice de Precios al Consumidor (IPC) ha mostrado incrementos significativos interanuales, lo que, en ausencia de una actualización proporcional de los salarios, impacta negativamente en el poder adquisitivo de los ingresos.

En este contexto, surge una inquietud recurrente dentro de la comunidad particularmente entre profesionales como los ingenieros en sistemas: ¿cuánto rinde realmente el salario a lo largo del tiempo?

Para abordar esta pregunta, en este trabajo se propone modelar la evolución de los salarios en distintos rubros, analizando su comportamiento en relación con indicadores económicos como:
    * El IPC, que refleja la variación de precios en la economía.
    * El Índice Big Mac, popularizado por The Economist, permite comparar el poder de compra de manera tangible a través del precio de un bien estandarizado.
Desde la materia Paradigmas de la Programación, se plantea abordar este problema utilizando el paradigma funcional.

## Información
### Personas
De cada persona se conoce su nombre, el rubro al que pertenece y su historial de salarios a lo largo del tiempo, donde cada registro indica un período y el sueldo correspondiente.
    Se cuenta con la siguiente información:
    --> Juan (Docente):
            Enero 2023 → $150.000
            Enero 2024 → $220.000
    --> Ana (Sistemas):
            Enero 2023 → $300.000
            Enero 2024 → $600.000
    --> Pedro (Salud):
            Enero 2023 → $200.000
            Enero 2024 → $350.000
### Índices económicos
Se dispone de los siguientes indicadores:
    --> IPC:
            Enero 2023 → 1.0
            Enero 2024 → 1.5
    --> Índice Big Mac:
            2023 → $1.500
            2024 → $3.000
Estos índices permiten analizar la variación de precios y el poder adquisitivo de los salarios.


Requerimientos
1- Dado un conjunto de personas y un rubro, saber cuántas pertenecen a ese rubro.
2- Dado un rubro y un período, calcular el sueldo promedio de las personas que lo integran en ese período.
3- Determinar el poder adquisitivo de una persona en un período, en función de la cantidad de Big Macs que puede adquirir con su sueldo.
4- Determinar la cantidad de Big Macs que pueden adquirirse con el sueldo promedio de un rubro en un período dado.
5- Determinar si alguna persona de un rubro puede comprar al menos una Big Mac en un período dado.
6- Obtener el mayor sueldo de un rubro en un período dado.

Bonus
7- Dado un rubro y un índice económico, determinar las variaciones salariales de sus integrantes en relación con dicho índice.
8- Dado un rubro y un índice económico, determinar si sus salarios presentan crecimiento real, considerando que esto ocurre cuando dichas variaciones no resultan negativas.
