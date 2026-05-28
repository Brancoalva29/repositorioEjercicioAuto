Proyecto: Automatización E2E - Flujo de Compra en Demoblaze

Descripción
Este proyecto implementa una prueba funcional automatizada (E2E) del flujo de compra en la página https://www.demoblaze.com/, utilizando Selenium WebDriver, Java y Cucumber bajo el patrón Page Object Model.
El objetivo es validar la correcta interacción del usuario desde el login hasta la finalización de la compra.


 Ejecución paso a paso

1. Clonar el repositorio
   git clone https://github.com/Brancoalva29/repositorioEjercicioAuto

2. Instalar dependencias
   mvn clean install

3. Ejecutar pruebas
   mvn test -Dcucumber.filter.tags="@CompraConCarrito"

   Los reportes se generarán automáticamente en la carpeta target/site/serenity.

Escenario automatizado:

Feature: Automatización WEB
Scenario Outline: Usuario Añade Producto Al Carrito

El flujo automatizado incluye:
1. Ingreso a la página principal.
2. Validación de carga correcta.
3. Login con credenciales válidas.
4. Selección de dos productos en distintas categorías.
5. Validación de alertas de agregado al carrito.
6. Visualización del carrito y verificación de productos.
7. Completar el formulario de compra.
8. Validar el modal de compra exitosa.

Ejemplo de datos:
| usuario | contrasena | categoria | producto | categoria2 | producto2 | nombre | pais | ciudad | tarjeta | mes | año |
| Branco3 | 123456 | phones | Sony xperia z5 | Laptops | MacBook air | Branco | Peru | Chiclayo | 1234567890123456 | Marzo | 2026 |


La prueba E2E valida exitosamente el flujo completo de compra en Demoblaze, demostrando que todos los componentes interactúan correctamente y que el proceso de compra se realiza sin errores.
