# Automatización de Pruebas API con Karate DSL – ServeRest

## Descripción

Este proyecto contiene la automatización de pruebas para los endpoints de gestión de usuarios de la API **ServeRest**, utilizando **Karate DSL** como framework de automatización para pruebas de API.

El objetivo del proyecto es validar el correcto funcionamiento de los endpoints mediante pruebas automatizadas que cubren el flujo CRUD (Create, Read, Update, Delete) de usuarios.

## Tecnologías utilizadas

* Java
* Maven
* Karate DSL
* Git / GitHub

## API bajo prueba

Se utilizó la API pública **ServeRest**, diseñada para practicar automatización de pruebas en APIs REST.

Endpoints automatizados:

* POST /usuarios
* GET /usuarios
* GET /usuarios/{id}
* PUT /usuarios/{id}
* DELETE /usuarios/{id}

## Escenarios automatizados

Se implementaron escenarios que validan el flujo completo de gestión de usuarios:

* Creación de usuario
* Consulta de lista de usuarios
* Consulta de usuario por ID
* Actualización de usuario
* Eliminación de usuario

## Validaciones realizadas

Durante las pruebas se validaron:

* Códigos de estado HTTP
* Contenido del response
* Creación correcta de registros
* Actualización de datos
* Eliminación de usuarios
* Manejo de identificadores inválidos

Se implementó además generación de datos dinámicos para evitar conflictos de datos durante la ejecución de las pruebas.

## Ejecución del proyecto

1. Clonar el repositorio

git clone https://github.com/Lalae08/karate-serverest

2. Ingresar al directorio del proyecto

cd karate-serverest

3. Ejecutar las pruebas

mvn clean test

## Reportes

Karate genera automáticamente reportes HTML con el resultado de la ejecución.

**Ubicación del reporte:**

target/karate-reports/karate-summary.html

## Observaciones detectadas durante las pruebas

Durante la ejecución de las pruebas se identificaron algunos comportamientos del API:

* El endpoint **PUT /usuarios/{id}** crea un nuevo usuario si el ID no existe.
* El endpoint **DELETE /usuarios/{id}** retorna código **200** incluso cuando el usuario no existe.

Estas observaciones fueron consideradas durante la validación de los escenarios automatizados.

## Autor

Proyecto desarrollado como parte de un reto técnico para automatización de pruebas de API utilizando Karate DSL.
