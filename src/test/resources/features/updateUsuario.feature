@updateUsuario
Feature: Obtener lista de usuarios

  Background:
    * url baseUrl
    * def postUsuario = callonce read('classpath:/features/postUsuario.feature@crearUsuario')
    * def bodyPostUsuario = read('classpath:/schemas/bodyPostUsuario.json')
    * def randomEmail = call read('classpath:/helpers/data.js')

  @actualizarUsuario
  Scenario Outline: Actualizar usuario correctamente
    Given path '/usuarios/' + postUsuario.id
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method PUT
    Then status 200
    And match response.message == "Registro alterado com sucesso"
    Examples:
      | nome              | email       | password | administrador |
      | TesterActualizado | randomEmail | test001  | true          |