# YachayKard · Backend

Aplicación monolito Jakarta EE: las pantallas JSF, los servicios y el acceso a datos están en el mismo proyecto Maven, en la raíz del repositorio (`pom.xml` y `src/`).

## Arquitectura en capas

- `modelo`: clases de dominio (POJO).
- `dao` y `dao/impl`: acceso a MySQL con JDBC y PreparedStatement.
- `servicio`: reglas de negocio, con pruebas JUnit 5 + Mockito.
- `bean`: Managed Beans de JSF (CDI).
- `rest`: servicios RESTful JAX-RS (`/api/historial/{id}` y `/api/riesgo/{id}`).
- `util`: conexión, cifrado de contraseñas (PBKDF2), filtro de sesión por rol y hora de Lima.

## Requisitos

JDK 17, Maven (o el `mvnw` incluido), Tomcat 10.1 y MySQL 8.

## Instalación

1. En MySQL Workbench, ejecutar en orden los scripts de `backend/basedatos/` (01 al 12). Antes del script 08 ejecutar `SET SQL_SAFE_UPDATES = 0;` y al final `SET SQL_SAFE_UPDATES = 1;`.
2. Copiar `src/main/resources/db.properties.example` como `db.properties` en la misma carpeta y escribir el usuario y la contraseña de MySQL (ese archivo no se sube al repositorio).
3. Abrir el proyecto en IntelliJ IDEA, configurar Tomcat 10.1 y ejecutar.
4. Entrar a `http://localhost:8080/yachaykard/`.

## Usuarios de prueba (datos ficticios)

| Usuario | Contraseña | Rol |
| --- | --- | --- |
| admin | Demo2026 | Administrador |
| docente | Demo2026 | Docente (tutor de 1° "A") |
| auxiliar | Demo2026 | Auxiliar |

## Pruebas

En IntelliJ: clic derecho en `src/test/java` → Run 'All Tests' (158 pruebas, no necesitan MySQL). Con Maven: `mvnw verify` genera el reporte de cobertura en `target/site/jacoco/index.html`.

## Limitaciones de esta versión

- **RF-13:** no se incluye la carga masiva desde la plantilla Excel del SIAGIE; los estudiantes se registran uno por uno.
- **RF-29:** descartado; el aviso por WhatsApp informa al apoderado en el momento, sin esperar el resumen mensual.
- El modelo de Weka se entrenó con datos ficticios.
- El aviso por WhatsApp abre un mensaje ya redactado (enlace wa.me); no se envía solo.
