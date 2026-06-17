@ignore
Feature: Signup Page Object

  Scenario: Realizar peticion POST al endpoint de registro
    Given url baseUrl + '/signup'
    And request { username: '#(username)', password: '#(password)' }
    When method POST
