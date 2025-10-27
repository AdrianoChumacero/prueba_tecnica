Feature: Actualizar usuario - ServeRest
Background:
  * url baseUrl
  * configure headers = { 'Content-Type': 'application/json' }
  * def responseSuccefull = read("succefull_put_usuario.json")
  * def responseFailed = read("failed_put_usuario.json")
  * def responseInvalid = read("invalidEmail_put_usuario.json")
  @usuarios @actualizar
  Scenario: Modificar información de un usuario existente
    * def randomEmail = 'usuario.karate.' + java.util.UUID.randomUUID() + '@test.com'
    * def nuevoUsuario =
    """
    {
      "nome": "Usuario Actualizar",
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
    And request { "nome": "Usuario Modificado", "email": "#(nuevoUsuario.email)", "password": "1234", "administrador": "true" }
    When method PUT
    Then status 200
    And match $ == responseSuccefull
@usuarios @actualizar
Scenario Outline: Intentar actualizar usuario con email no válido
  Given path 'usuarios', userId = "2hvqfwTK1nc7JRaE"
  And request { "nome": "Usuario Invalid Email", "email": "#(email)", "password": "1234", "administrador": "true" }
  When method PUT
  Then status 400
  And match $ == responseInvalid

  Examples:
    | email          |
    | "sadasfasfasf.bv" |

@usuarios @actualizar
Scenario: Intentar actualizar usuario con email ya registrado
  # Crear primer usuario
* def email1 = 'usuario.karate.' + java.util.UUID.randomUUID() + '@test.com'
* def user1 =
"""
{
  "nome": "Usuario Uno",
  "email": "#(email1)",
  "password": "1234",
  "administrador": "true"
}
"""
Given path 'usuarios'
And request user1
When method POST
Then status 201
* def userId1 = response._id

# Crear segundo usuario
* def email2 = 'usuario.karate.' + java.util.UUID.randomUUID() + '@test.com'
* def user2 =
"""
{
  "nome": "Usuario Dos",
  "email": "#(email2)",
  "password": "1234",
  "administrador": "true"
}
"""
Given path 'usuarios'
And request user2
When method POST
Then status 201
* def userId2 = response._id

# Intentar actualizar segundo usuario con el email del primero
Given path 'usuarios', userId2
And request { "nome": "Usuario Dos Modificado", "email": "#(email1)", "password": "1234", "administrador": "true" }
When method PUT
Then status 400
And match $ == responseFailed