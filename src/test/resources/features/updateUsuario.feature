@updateUsuario
Feature: Obtener lista de usuarios

  Background:
    * url baseUrl
    * def postUsuario = callonce read('classpath:/features/postUsuario.feature@crearUsuario')
    * def bodyPostUsuario = read('classpath:/schemas/bodyPostUsuario.json')
    * def randomEmail = call read('classpath:/helpers/data.js')
    * def idInvalido = '123abc123abc1234'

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

    #Se observó que el PUT crea un nuevo usuario al enviarle un id inexistente (es válido según el diseño de cada API)
  Scenario Outline: Actualizar usuario con id inválido
    Given path '/usuarios/' + idInvalido
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method PUT
    Then status 201
    And match response.message == "Cadastro realizado com sucesso"
    And match response._id != idInvalido
    Examples:
      | nome              | email       | password | administrador |
      | TesterActualizado | randomEmail | test001  | true          |

  Scenario Outline: Actualizar usuario con email duplicado
    * def getUsuario = callonce read('classpath:/features/getUsuarios.feature@listarUsuarios')
    Given path '/usuarios/' + getUsuario._id
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method PUT
    Then status 400
    And match response.message == "Este email já está sendo usado"
    Examples:
      | nome   | email            | password | administrador |
      | Tester | getUsuario.email | test001  | true          |