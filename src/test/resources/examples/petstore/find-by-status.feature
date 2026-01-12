Feature: Buscar mascota por estado

  Background:
    * url baseUrl

  Scenario: Buscar estado y consultar por estado
    #obtenemos randomId y mascotaBase de karateconf
    //creamos mascota
    * def idMascota = idAleatorio()
    * def nombreMascota = 'Perlita-' + idMascota
    * def payloadMascota = mascotaBase()
    * set payloadMascota.id = idMascota
    * set payloadMascota.name = nombreMascota
    * set payloadMascota.status = 'available'

    
    Given path 'pet'
    And request payloadMascota
    When method post
    Then status 200

    * def nombreActualizado = 'Canela' + idMascota
    * def payloadActualizado = mascotaBase()
    * set payloadActualizado.id = idMascota
    * set payloadActualizado.name = nombreActualizado
    * set payloadActualizado.status = 'sold'

    Given path 'pet'
    And request payloadActualizado
    When method put
    Then status 200

    Given path 'pet/findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    And match response contains deep { id: #(idMascota), status: 'sold' }
    * print 'Respuesta consultar por estado, cantidad:', response.length
