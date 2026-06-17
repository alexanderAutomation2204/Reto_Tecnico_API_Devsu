Feature: Pruebas del endpoint de registro - https://api.demoblaze.com/signup

  Background:
    * def signupPage = 'classpath:pages/SignupPage.feature'

  Scenario: TC01 - Crear un nuevo usuario exitosamente
    * def username = 'user_' + java.lang.System.currentTimeMillis()
    * def password = 'Test1234'
    * call read(signupPage) { username: '#(username)', password: '#(password)' }
    * match responseStatus == 200
    * print 'TC01 - Username creado:', username
    * print 'TC01 - Respuesta:', response

  Scenario: TC02 - Intentar crear un usuario ya existente
    * def username = 'reto_exist_' + java.lang.System.currentTimeMillis()
    * def password = 'Test1234'
    # Primera llamada: crea el usuario
    * call read(signupPage) { username: '#(username)', password: '#(password)' }
    * match responseStatus == 200
    # Segunda llamada: el usuario ya existe
    * call read(signupPage) { username: '#(username)', password: '#(password)' }
    * match responseStatus == 200
    * match response.errorMessage contains 'exist'
    * print 'TC02 - Username duplicado:', username
    * print 'TC02 - Respuesta:', response
