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
    * def id = response._id
    And match response.message == "Cadastro realizado com sucesso"
    And match id != null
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

  Scenario Outline: Crear usuario con email inválido
    Given path '/usuarios'
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = '<email>'
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method POST
    Then status 400
    And match response.email == "email deve ser um email válido"
    Examples:
      | nome   | email        | password | administrador |
      | Tester | tester@email | test001  | true          |

  Scenario Outline: Crear usuario sin nome
    Given path '/usuarios'
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method POST
    Then status 400
    And match response.nome == "nome não pode ficar em branco"
    Examples:
      | nome | email       | password | administrador |
      |      | randomEmail | test001  | true          |

  Scenario Outline: Crear usuario sin email
    Given path '/usuarios'
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = '<email>'
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method POST
    Then status 400
    And match response.email == "email não pode ficar em branco"
    Examples:
      | nome   | email | password | administrador |
      | Tester |       | test001  | true          |

  Scenario Outline: Crear usuario sin password
    Given path '/usuarios'
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method POST
    Then status 400
    And match response.password == "password não pode ficar em branco"
    Examples:
      | nome   | email       | password | administrador |
      | Tester | randomEmail |          | true          |

  Scenario Outline: Crear usuario sin administrador
    Given path '/usuarios'
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = '<nome>'
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = '<password>'
    * set bodyPostUsuario.administrador = '<administrador>'
    When method POST
    Then status 400
    And match response.administrador == "administrador deve ser 'true' ou 'false'"
    Examples:
      | nome   | email       | password | administrador |
      | Tester | randomEmail | test001  |               |

  Scenario Outline: Crear usuario con valores nulos
    Given path '/usuarios'
    And request bodyPostUsuario
    * set bodyPostUsuario.nome = <nome>
    * set bodyPostUsuario.email = <email>
    * set bodyPostUsuario.password = <password>
    * set bodyPostUsuario.administrador = <administrador>
    When method POST
    Then status 400
    And match response.nome == "nome deve ser uma string"
    And match response.email == "email deve ser uma string"
    And match response.password == "password deve ser uma string"
    And match response.administrador == "administrador deve ser 'true' ou 'false'"
    Examples:
      | nome | email | password | administrador |
      | null | null  | null     | null          |

