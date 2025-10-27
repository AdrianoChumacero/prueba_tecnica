Feature: Buscar usuario por ID - ServeRest

Background:
  * url baseUrl
  * configure headers = { 'Content-Type': 'application/json' }
  * def responseSuccefull = read("succefull_get_usuario_id.json")
  * def responseFailed = read("failed_get_usuario_id.json")
  * def responseNotFound = read("notfound_get_usuario_id.json")

@usuarios @buscar
Scenario: Consultar usuario por ID existente
  * def randomEmail = 'usuario.karate.' + java.util.UUID.randomUUID() + '@test.com'
  * def nuevoUsuario =
  """
  {
    "nome": "Usuario Consulta",
    "email": "#(randomEmail)",
    "password": "1234",
    "administrador": "true"
  }
  """
  Given path 'usuarios'
  And request nuevoUsuario
  When method POST
  Then status 201
  * def userId = response._id

  Given path 'usuarios', userId
  When method GET
  Then status 200
  And match $ == responseSuccefull
@usuarios @buscar
Scenario Outline: Consultar usuario con ID inválido
  Given path 'usuarios', _id
  When method GET
  Then status 400
  And match $ == responseFailed

  Examples:
    | _id                 |
    | 123456789012345     |
    | 12345678901234567   |

@usuarios @buscar
Scenario Outline: Consultar usuario con ID de 16 caracteres inexistente
  Given path 'usuarios', _id
  When method GET
  Then status 400
  And match $ == responseNotFound

  Examples:
    | _id                 |
    | 000000adasdsafaf    |
    | 111111fdfsgncvnv    |
    | 222222dfsdfsfsdf    |