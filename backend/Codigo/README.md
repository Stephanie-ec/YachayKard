Código del backend

El código fuente está en la raíz del repositorio, no en esta carpeta:

pom.xml: proyecto Maven y dependencias.
src/main/java/pe/edu/utp/yachaykard/: código Java (modelo, dao, servicio, bean, rest, util).
src/main/webapp/: páginas JSF (.xhtml).
src/main/resources/: datos de entrenamiento de Weka y la plantilla RegNotas del SIAGIE.
src/test/java/: pruebas unitarias.

Se dejó en la raíz para que Maven, IntelliJ IDEA y GitHub Actions (análisis con SonarQube Cloud) funcionen sin cambios.
