Proyecto: Automatización HTTP - Petstore API (Store)

Descripción
Este proyecto implementa pruebas automatizadas sobre el servicio de ejemplo **Petstore Swagger API**, utilizando **Java + Cucumber + RestAssured**.
El objetivo es validar las operaciones CRUD (Create, Read, Update, Delete) sobre el recurso **User** de la API.


Ejecución paso a paso

1. Clonar el repositorio
   git clone https://github.com/Brancoalva29/repositorioEjercicioAuto

2. Instalar dependencias
   mvn clean install

3. Ejecutar pruebas
   mvn test -Dcucumber.filter.tags="@AutoHTTP"

   Los reportes se generarán automáticamente en la carpeta target/site/serenity.

Escenarios automatizados:

Feature: Automatización HTTP - Petstore API (Store)

1. **POST - Crear usuario**
   - Endpoint: `/user/createWithList`
   - Envía un JSON con datos de usuario.
   - Valida código 200 y mensaje `"ok"` en la respuesta.

2. **GET - Consultar usuario**
   - Endpoint: `/user/0`
   - Valida código 404 (usuario no encontrado).
   - Imprime la respuesta del API.

3. **PUT - Actualizar usuario**
   - Endpoint: `/user/brancoalva29`
   - Envía un JSON con datos actualizados.
   - Valida código 200.
   - Imprime la respuesta del API.

4. **DELETE - Eliminar usuario**
   - Endpoint: `/user/0`
   - Valida código 404 (usuario inexistente).


Conclusión
La prueba automatizada valida correctamente las operaciones para los servicios Rest del usuario. Se pudo revisar las respuestas de las APIS y su contenido.
