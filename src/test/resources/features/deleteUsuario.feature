@deleteUsuario
Feature: Obtener lista de usuarios

  Background:
    * url baseUrl
    * def postUsuario = callonce read('classpath:/features/postUsuario.feature@crearUsuario')
    * def idInvalido = '123abc123abc1234'

  @eliminarUsuario
  Scenario: Eliminar usuario correctamente
    Given path '/usuarios/' + postUsuario.id
    When method DELETE
    Then status 200
    And match response.message == "Registro excluído com sucesso"

  Scenario: Eliminar usuario inexistente
    Given path '/usuarios/' + idInvalido
    When method DELETE
    Then status 200
    And match response.message == "Nenhum registro excluído"




