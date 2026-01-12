EJERCICIO 2 API - Karate Petstore QA

Vamos hacer el uso de esta API https://petstore.swagger.io/ , para hacer pruebas de servicios REST como tal un CRUD que nos ayude a añadir una mascota a la tienda, buscar la mascota por ID tambien vamos a actualizar el nombre de la mascota y el estatus a sold posteriormente a consultar por estatus modificado.
-----------------------------------------------------------------------------------------------
**Requisitos de versiones**
- JDK: 17 
- Maven: 3.9.1
- Karate: 1.4.0 

Maven Archetype
GruoupId: com.intuit.karate
ArtefactId: karate-archetype
Version: 1.4.1


-----------------------------------------------------------------------------------------------
**Ejecucion paso a paso**
1) Abrir una terminal en la raiz del proyecto
2) Ejecutar todas las pruebas:
   desde la terminal ubicarnos el proyecto mvn -Dtest=PetstoreRunner test
   o desde el IDE en el archivo PetstoreRunner.java presionar play

3) Revisar los reportes en este directorio de carpetas:
   target/karate-reports/karate-summary.html


