@getUsuarioById
Feature: Obtener un usuario

  Background:
    * url baseUrl
    * def postUsuario = callonce read('classpath:/features/postUsuario.feature@crearUsuario')
    * def idInvalido = '123abc123abc1234'

  @obtenerUsuario
  Scenario: Obtener un usuario correctamente
    Given path '/usuarios/' + postUsuario.id
    When method GET
    Then status 200
    And match response.nome == '#string'
    And match response.email == '#regex ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$'
    And match response.administrador == "true" || "false"
    And match response._id != null

  Scenario: Obtener un usuario con id inválido
    Given path '/usuarios/' + idInvalido
    When method GET
    Then status 400
    And match response.message == "Usuário não encontrado"



