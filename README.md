# YachayKard

La asistencia, la conducta y las notas se registran por separado y a mano, y el tutor suele enterarse tarde de que un alumno va mal. YachayKard es una aplicación web que reúne los tres registros, clasifica el riesgo de cada estudiante (bajo, medio o alto), prepara el aviso de WhatsApp para el apoderado y exporta las notas a la plantilla del SIAGIE.

**Resultado:** 31 de 32 requerimientos implementados, 158 pruebas y 75,9 % de cobertura en la capa de servicio.

> **Límite conocido:** el modelo de riesgo (Weka) se entrenó con datos de prueba, no con datos reales de un colegio.

## Diagramas

**Casos de uso**

![Diagrama de casos de uso de YachayKard](diagramas/diagrama_casos_de_uso.png)

**Componentes**

![Diagrama de componentes de YachayKard](diagramas/diagrama_componentes.png)

**Clases**

![Diagrama de clases de YachayKard](diagramas/diagrama_clases.png)

**Base de datos**

![Diagrama de la base de datos de YachayKard](diagramas/diagrama_base_de_datos.png)

## Descripción

Sistema web de gestión académica para colegios públicos del Perú: asistencia, calificaciones por competencias, incidencias, predicción del riesgo de deserción con Weka, alertas al tutor, avisos al apoderado por WhatsApp y exportación de notas a la plantilla RegNotas del SIAGIE.

**Curso:** Desarrollo Web Integrado (UTP) · Grupo 2

## Integrantes

| Integrante | Módulo |
| --- | --- |
| Stephanie Nicoll Espinoza Chavez (líder técnica) | M1: institución, usuarios, auxiliar, riesgo y alertas |
| Ares Rodriguez | M2: estudiantes, apoderados, matrícula, estructura, bandeja del tutor y WhatsApp |
| Zair Corpus Quispe | M3: periodos, calificaciones, asignaciones, cierre del periodo y exportación SIAGIE |
| Julio Mallaupoma | M4: asistencia, justificaciones, incidencias y catálogo |

## Estructura de la entrega (proyecto monolito → estructura backend)

| Ruta | Contenido |
| --- | --- |
| `backend/Codigo/` | Explica dónde está el código (la raíz: `pom.xml` y `src/`) |
| `backend/basedatos/` | Scripts MySQL 01 al 12 |
| `backend/documentacion/javadoc/` | Documentación Javadoc (abrir `index.html`) |
| `backend/DiagramaClases.png` | Diagrama de clases |
| `backend/InformePrueba*.pdf` | Pruebas estática de código, de rendimiento y de seguridad |
| `backend/README.md` | Cómo instalar y ejecutar |
| `InformeFinal.pdf`, `ProjectCharter.pdf` | Documentación del proyecto |

## Tecnologías

Jakarta EE 10 (JSF Mojarra 4, CDI Weld, JAX-RS Jersey), Tomcat 10.1, JDK 17, Maven, JDBC con patrón DAO, MySQL 8, Bootstrap 5.3, Weka 3.8 (árbol J48), Apache POI 5, JUnit 5, Mockito, JaCoCo y SonarQube Cloud.
