@ignore
Feature: Login Page Object

  Scenario: Realizar peticion POST al endpoint de inicio de sesion
    Given url baseUrl + '/login'
    And request { username: '#(username)', password: '#(password)' }
    When method POST
