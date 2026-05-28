@AutoHTTP
Feature: Automatizacion HTTP - Petstore API (Store)

  #----------------------------------------POST----------------------------------------
  @crearusuario
    Scenario: Creo un usuario
        Given que preparo el json
        """
        [
          {
            "id": 1,
            "username": "brancoalva29",
            "firstName": "Branco",
            "lastName": "Alva",
            "email": "brancoalva29@hotmail.com",
            "password": "psw123",
            "phone": "942021528",
            "userStatus": 1
          }
        ]
        """
        When envio la peticion "POST" al endpoint "/user/createWithList"
        Then la respuesta debe tener codigo 200
        And el cuerpo debe contener el "message" "ok"
        And imprimo el valor de la respuesta del api


   #----------------------------------------GET----------------------------------------
   @consultarusuario
    Scenario: Consulto un usuario
      When envio la peticion "GET" al endpoint "/user/0"
      Then la respuesta debe tener codigo 404
      And imprimo el valor de la respuesta del api

  #----------------------------------------PUT----------------------------------------
  @ActualizarUsuario
    Scenario: Actualizar un usuario
      Given que preparo el json
      """
      {
        "id": 0,
        "username": "string",
        "firstName": "string",
        "lastName": "string",
        "email": "string",
        "password": "string",
        "phone": "string",
        "userStatus": 0
      }
      """
      When envio la peticion "PUT" al endpoint "/user/brancoalva29"
      Then la respuesta debe tener codigo 200
      And imprimo el valor de la respuesta del api

  #----------------------------------------DELETE----------------------------------------
  @EliminarUsuario
    Scenario: Eliminar un usuario
      When envio la peticion "DELETE" al endpoint "/user/0"
      Then la respuesta debe tener codigo 404





