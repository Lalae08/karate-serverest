# QA Backend Automation Challenge - ServeRest

## Tecnologías
- Karate DSL
- Maven
- Java
- JUnit 5

## Cómo ejecutar

mvn test

## Estructura del proyecto

features → tests
schemas → validaciones JSON
helpers → generación de datos

## Estrategia de automatización

Se implementó una suite de pruebas basada en Karate DSL siguiendo el patrón de separación por endpoint.

Se cubrieron:
- Casos positivos
- Casos negativos
- Validación de esquema JSON
- Generación dinámica de datos para evitar duplicados

## Endpoints probados

GET /usuarios
POST /usuarios
GET /usuarios/{id}
PUT /usuarios/{id}
DELETE /usuarios/{id}