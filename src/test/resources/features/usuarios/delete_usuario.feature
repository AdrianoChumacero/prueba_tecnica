Feature: Eliminar usuario - ServeRest
Background:
  * url baseUrl
  * configure headers = { 'Content-Type': 'application/json' }
  @usuarios @eliminar
  Scenario: Eliminar usuario existente
    * def randomEmail = 'usuario.karate.' + java.util.UUID.randomUUID() + '@test.com'
    * def nuevoUsuario =
    """
    {
      "nome": "Usuario Eliminar",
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
    When method DELETE
    Then status 200
    And match response.message == "Registro excluído com sucesso"
