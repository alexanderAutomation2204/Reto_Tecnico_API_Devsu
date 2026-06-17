# Conclusiones y Hallazgos - Reto API Demoblaze

## Endpoints Analizados

- `POST https://api.demoblaze.com/signup`
- `POST https://api.demoblaze.com/login`

---

## Hallazgos por Caso de Prueba

### TC01 - Crear un nuevo usuario

- El endpoint `/signup` acepta cualquier combinación de username/password en texto plano.
- La respuesta exitosa retorna HTTP 200 con cuerpo vacío (`""`) o `null`.
- No existe validación de complejidad de contraseña ni formato de username.
- **Hallazgo de seguridad:** no hay rate limiting aparente, lo que permite la creación masiva de cuentas sin restricción.

### TC02 - Intentar crear un usuario ya existente

- La API retorna HTTP 200 (no 409 Conflict) cuando el usuario ya existe.
- El cuerpo de respuesta es `"This user already exist."`.
- **Hallazgo:** el uso de HTTP 200 para un error de negocio no sigue las buenas prácticas REST; debería retornar `409 Conflict`.

### TC03 - Login con credenciales correctas

- La respuesta exitosa retorna HTTP 200 con el token en formato: `"Auth_token: <valor_del_token>"`.
- El token viene embebido en un string plano, no en un JSON estructurado.
- **Hallazgo:** lo ideal sería retornar un JSON como `{ "token": "..." }` para facilitar el consumo por parte de los clientes.

### TC04 - Login con credenciales incorrectas

- Cuando la contraseña es incorrecta, la API retorna HTTP 200 con el cuerpo `"Wrong password."`.
- Cuando el usuario no existe, retorna HTTP 200 con cuerpo `null`.
- **Hallazgo:** ambos casos de error retornan HTTP 200; lo correcto según REST sería `401 Unauthorized`.

---

## Conclusiones Generales

### 1. Consistencia en Códigos HTTP

La API no sigue el estándar REST correctamente. Todos los errores (usuario existente, contraseña incorrecta) retornan HTTP 200. Lo correcto sería usar `409` para duplicados y `401` para credenciales inválidas.

### 2. Seguridad

- Las contraseñas viajan en texto plano en el body del request.
- No se observó uso de HTTPS obligatorio desde el cliente (aunque el servidor usa HTTPS).
- No hay mecanismo visible de bloqueo por intentos fallidos (brute force).

### 3. Estructura de Respuesta

Las respuestas son strings planos en lugar de JSON estructurado, lo que dificulta el manejo programático de errores en aplicaciones cliente.

### 4. Patrón POM en Karate

El patrón Page Object Model se adapta bien a Karate mediante *callable features*:

- Los **Page Objects** (`@ignore`) abstraen la llamada HTTP (URL + request + method).
- Los **Test Features** invocan los page objects con `call read(...)` y se encargan únicamente de las aserciones.
- Esto promueve la reutilización y el mantenimiento centralizado de endpoints.

### 5. Karate como Herramienta

Karate resulta muy productivo para pruebas de API REST al combinar Gherkin (legibilidad) con capacidades de aserción potentes y sin necesidad de código Java adicional para la mayoría de los escenarios.
