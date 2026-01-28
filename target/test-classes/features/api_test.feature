Feature: API Tests with Karate

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  Scenario: CP01 Crear nuevo post
    Given path '/posts'
    And request
      """
      {
        "title": "Mi primer post1111",
        "body": "Contenido de prueba",
        "userId": 1
      }
      """
    When method post
    Then status 201
    And match response.title == 'Mi primer post1111'
    And match response.body == 'Contenido de prueba'
    And match response.userId == 1
    And match response.id != null

  Scenario: CP02 Listar usuarios
    Given path '/users'
    When method get
    Then status 200
    And match each response contains { id: '#notnull', name: '#notnull', username: '#notnull', email: '#@' }


  Scenario: CP03 Listar comentarios de un post
    Given path '/comments'
    And param postId = 1
    When method get
    Then status 200
    And match each response contains { id: '#notnull', name: '#notnull', email: '#string', body: '#notnull' }
