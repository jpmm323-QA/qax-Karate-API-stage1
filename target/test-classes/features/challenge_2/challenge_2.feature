Feature: Automatización de los servicios del challenge 2
  Background:
    * url 'https://practice.expandtesting.com/notes/api/'


  Scenario: Consultar el servicio de Health
    Given path 'health-check'
    When method GET
    Then status 200
    * print response
    * match response.message == 'Notes API is Running'

  Scenario: Creación de usuario
    Given path 'users/register'
    * request
      """
      {
        "name": "Juan Pablo M",
        "email": "juanqa4@mail.com",
        "password": "Test1234"
      }
      """
    When method POST
    Then status 201
    * print response
    * match response.message == 'User account created successfully'
    #* match each response contains { data[id]: '#notnull', name: '#notnull', username: '#notnull', email: '#@' }
    * match response.data.id == '#notnull'
    * match response.data.email == '#@'

  Scenario: Inicio de sesión exitoso
    Given path 'users/login'
    * request
    """
      {
        "email": "juanqa4@mail.com",
        "password": "Test1234"
      }
      """
    When method POST
    Then status 200
    * print response
    * match response.message == 'Login successful'
    * def token = response.data.token
    * print token
