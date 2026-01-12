Feature: Crear mascota

  Background:
    * url baseUrl

  Scenario: Crear una mascota
    * def idMascota = idAleatorio()
    * def nombreMascota = 'Chivirika-' + idMascota
    * def payloadMascota = mascotaBase()
    * set payloadMascota.id = idMascota
    * set payloadMascota.name = nombreMascota
    * set payloadMascota.status = 'available'

    Given path 'pet'
    And request payloadMascota
    When method post
    Then status 200
    And match response.id == idMascota
    And match response.name == nombreMascota
    And match response.status == 'available'
    * print 'Respuesta crear mascota:', response
