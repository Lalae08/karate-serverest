@postUsuario
Feature: Crear usuario

  Background:
    * url baseUrl
    * def bodyPostUsuario = read('classpath:/schemas/bodyPostUsuario.json')
    * def randomEmail = call read('classpath:/helpers/data.js')

  @crearUsuario
  Scenario Outline: Crear nuevo usuario correctamente
    Given path '/usuarios'
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method POST
    Then status 201
    And match response.message == "Cadastro realizado com sucesso"
    * def id = response._id
    Examples:
      | nome   | email       | password | administrador |
      | Tester | randomEmail | test001  | true          |

  Scenario Outline: Crear usuario con email duplicado
    * def getUsuario = callonce read('classpath:/features/getUsuarios.feature@listarUsuarios')
    Given path '/usuarios'
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method POST
    Then status 400
    And match response.message == "Este email já está sendo usado"
    Examples:
      | nome   | email            | password | administrador |
      | Tester | getUsuario.email | test001  | true          |


