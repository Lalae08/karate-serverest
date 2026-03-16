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
    * def id = response.usuarios[1]._id
    #Valida que la cantidad de usuarios coincida con 'quantidadde'
    * def listaUsuarios = response.usuarios
    And match response.quantidade == karate.sizeOf(listaUsuarios)