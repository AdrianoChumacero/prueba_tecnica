Feature: Crear usuario - ServeRest

Background:
  * url baseUrl
  * configure headers = { 'Content-Type': 'application/json' }

@usuarios @crear
Scenario: Crear usuario y luego intentar duplicarlo
  # Generar email aleatorio
  * def randomEmail = 'usuario.karate.' + java.util.UUID.randomUUID() + '@test.com'
  * def nuevoUsuario =
  """
  {
    "nome": "Usuario Karate",
    "email": "#(randomEmail)",
    "password": "1234",
    "administrador": "true"
  }
  """
  * def responseSuccefull = read("succefull_post_usuarios.json")
  * def responseFailed = read("failed_post_usuarios.json")

  # Crear usuario
  Given path 'usuarios'
  And request nuevoUsuario
  When method POST
  Then status 201
  And match $ == responseSuccefull

  # Intentar crear de nuevo con el mismo email
  Given path 'usuarios'
  And request nuevoUsuario
  When method POST
  Then status 400
  And match $ == responseFailed
