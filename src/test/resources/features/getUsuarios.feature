@getUsuarios
Feature: Obtener lista de usuarios

  Background:
    * url baseUrl


  @listarUsuarios
  Scenario: Listar usuarios correctamente
    Given path '/usuarios'
    When method GET
    Then status 200
    And match response.usuarios != null
    * def email = response.usuarios[1].email
    * print email