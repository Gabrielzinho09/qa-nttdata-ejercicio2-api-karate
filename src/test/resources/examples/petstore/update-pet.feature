Feature: Buscar mascota

  Background:
    * url baseUrl

  Scenario: Buscar nombre y estado de una mascota
    * def idMascota = idAleatorio()
    * def nombreMascota = 'Chuky-' + idMascota
    * def payloadMascota = mascotaBase()
    * set payloadMascota.id = idMascota
    * set payloadMascota.name = nombreMascota
    * set payloadMascota.status = 'available'

    Given path 'pet'
    And request payloadMascota
    When method post
    Then status 200

    * def nombreActualizado = 'Chuky-Sold-' + idMascota
    * def payloadActualizado = mascotaBase()
    * set payloadActualizado.id = idMascota
    * set payloadActualizado.name = nombreActualizado
    * set payloadActualizado.status = 'sold'

    Given path 'pet'
    And request payloadActualizado
    When method put
    Then status 200
    And match response.id == idMascota
    And match response.name == nombreActualizado
    And match response.status == 'sold'
    * print 'Respuesta Buscar:', response
