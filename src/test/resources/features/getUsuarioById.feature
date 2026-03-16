@getUsuarioById
Feature: Obtener un usuario

  Background:
    * url baseUrl
    * def postUsuario = callonce read('classpath:/features/postUsuario.feature@crearUsuario')

  @obtenerUsuario
  Scenario: Obtener un usuario correctamente
    Given path '/usuarios/' + postUsuario.id
    When method GET
    Then status 200
    And match response != null

