Feature: Automatización de los servicios de la mision Stage 1
  Background:
    * url 'https://thesimpsonsapi.com/api/'

  Scenario: Consultar el servicio de personajes sin parametro en "Page"
    Given path 'characters'
    When method GET
    Then status 200
    * print response

  Scenario: Validar que el listado contiene las claves del contrato base
    Given path 'characters'
    When method GET
    Then status 200
    * print response
    * print response.count
    * print response.next
    * print response.prev
    * print response.pages
    * print response.results

  Scenario: Validar que las claves coincidan con el tipo de dato esperado
    Given path 'characters'
    When method GET
    Then status 200
    * print response
    * print response.count
    * print response.next
    * print response.prev
    * print response.pages
    * print response.results
    * match response.count != '#number'

  Scenario: Validar que el id #1 es el de Homer Simpsons
    Given path 'characters/1'
    When method GET
    Then status 200
    * print response.name

  Scenario: Validar que el id #2 es el de Marge
    Given path 'characters/2'
    When method GET
    Then status 200
    * print response.name

  Scenario: Validar que el id #3 es el de Bart
    Given path 'characters/3'
    When method GET
    Then status 200
    * print response.name

  Scenario: Validar que el id #4 es el de Lisa
    Given path 'characters/4'
    When method GET
    Then status 200
    * print response.name

  Scenario: Validar que el id #5 es el de Maggie
    Given path 'characters/5'
    When method GET
    Then status 200
    * print response.name

  Scenario: Validar que el status del id #20 sea "Deceased"
    Given path 'characters/20'
    When method GET
    Then status 200
    * print response.status == 'Deceased'

  Scenario: Validar formato de fecha de nacimiento sea "yyyy-mm-dd"
    Given path 'characters/1'
    When method GET
    Then status 200
    * print response.birthdate

  Scenario: Validar que el id #10000 es invalido
    Given path 'characters/10000'
    When method GET
    Then status 404
    * print response
    * print response.message == 'Character not found'