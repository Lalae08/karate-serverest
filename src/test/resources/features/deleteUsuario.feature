@deleteUsuario
Feature: Obtener lista de usuarios

  Background:
    * url baseUrl
    * def postUsuario = callonce read('classpath:/features/postUsuario.feature@crearUsuario')
    * def bodyPostUsuario = read('classpath:/schemas/bodyPostUsuario.json')
    * def randomEmail = call read('classpath:/helpers/data.js')

  @eliminarUsuario
  Scenario: Eliminar usuario correctamente
    Given path '/usuarios/' + postUsuario.id
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method DELETE
    Then status 200
    And match response.message == "Registro excluído com sucesso"




