Feature: Obtener lista de usuarios - ServeRest

Background:
  * url baseUrl
  * configure headers = { 'Content-Type': 'application/json' }
  * path usuarios = '/usuarios'

@usuarios @listar
Scenario: Obtener todos los usuarios registrados
  When method GET
  Then status 200
  # Validar que quantity sea un número mayor o igual a 0
  * match response.quantidade == '#? _ >= 0'

@usuarios @listar
Scenario Outline: Obtener usuarios filtrando por parámetros válidos
  * params { _id: '#(ID)', nome: '#(nombre)', email: '#(email)', password: '#(password)', administrador: '#(admin)' }
  When method GET
  Then status 200

  Examples:
    | ID | nombre | email       | password | admin |
    |    | Juan   | juan@mail.com | 1234     | true  |
    |    | Ana    | ana@mail.com  | 5678     | false |
