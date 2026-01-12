Feature: Buscar mascota por ID

  Background:
    * url baseUrl

  Scenario: Buscar mascota ingresada por ID
    * def idMascota = idAleatorio()
    * def nombreMascota = 'Choco-' + idMascota
    * def payloadMascota = mascotaBase()
    * set payloadMascota.id = idMascota
    * set payloadMascota.name = nombreMascota
    * set payloadMascota.status = 'available'

    Given path 'pet'
    And request payloadMascota
    When method post
    Then status 200

    Given path 'pet', idMascota
    When method get
    Then status 200
    And match response.id == idMascota
    And match response.name == nombreMascota
    * print 'Respuesta consultar por ID:', response
