Feature: Pruebas del endpoint de inicio de sesion - https://api.demoblaze.com/login

  Background:
    * def loginPage = 'classpath:pages/LoginPage.feature'
    * def signupPage = 'classpath:pages/SignupPage.feature'

  Scenario: TC03 - Iniciar sesion con usuario y contrasena correctos
    * def username = 'login_ok_' + java.lang.System.currentTimeMillis()
    * def password = 'Test1234'
    # Crear el usuario primero para garantizar que exista
    * call read(signupPage) { username: '#(username)', password: '#(password)' }
    # Iniciar sesion con credenciales correctas
    * call read(loginPage) { username: '#(username)', password: '#(password)' }
    * match responseStatus == 200
    * match response contains 'Auth_token'
    * print 'TC03 - Login exitoso. Token recibido:', response

  Scenario: TC04 - Iniciar sesion con usuario y contrasena incorrectos
    * def username = 'login_fail_' + java.lang.System.currentTimeMillis()
    * def correctPassword = 'ClaveCorrecta123'
    * def wrongPassword = 'ClaveIncorrecta999'
    # Crear el usuario con la clave correcta
    * call read(signupPage) { username: '#(username)', password: '#(correctPassword)' }
    # Intentar login con clave incorrecta
    * call read(loginPage) { username: '#(username)', password: '#(wrongPassword)' }
    * match responseStatus == 200
    * assert response == null || karate.toString(response).contains('Wrong')
    * print 'TC04 - Login fallido esperado. Respuesta:', response
