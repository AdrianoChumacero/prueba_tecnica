# Reto Técnico ServeRest - Karate

Resumen
- Proyecto de pruebas automatizadas API REST usando Karate (versión definida en el proyecto: 1.4.1).
- Ejecuta suites de features ubicadas en `src/test/resources/features`.
- Genera reportes HTML en `target/karate-reports`.

Archivos clave
- [pom.xml](pom.xml) — configuración Maven y dependencias (incluye `karate-junit5`).
- [src/test/resources/features/usuarios/put_usuario.feature](src/test/resources/features/usuarios/put_usuario.feature) — ejemplo de escenario para actualizar usuarios.
- [target/karate-reports/karate-summary.html](target/karate-reports/karate-summary.html) — reporte resumen generado tras la ejecución.
- [target/karate-reports/karate-timeline.html](target/karate-reports/karate-timeline.html) — timeline visual de ejecución.
- [target/surefire-reports/TEST-com.reto.runners.RunnerUsuariosTest.xml](target/surefire-reports/TEST-com.reto.runners.RunnerUsuariosTest.xml) — salida de Surefire para integración con CI.
- [.vscode/settings.json](.vscode/settings.json) — ajustes del workspace (si aplica).

Requisitos
- Java 11 (el proyecto configura `<maven.compiler.source>` y `<target>` a 11).
- Maven instalado (3.x).
- Conexión a la API bajo prueba (definir la URL base).

Instalación local
1. Verificar Java y Maven:
   - java -version
   - mvn -v

2. Instalar Java 11 (Windows):
   - Descargar OpenJDK 11 o instalar via package manager.
   - Configurar variable de entorno JAVA_HOME (por ejemplo: C:\Program Files\Java\jdk-11).
   - Añadir %JAVA_HOME%\bin al PATH.
   - Verificar con: java -version

3. Instalar Maven (Windows):
   - Descargar Apache Maven o instalar via package manager (chocolatey: choco install maven).
   - Configurar variable de entorno M2_HOME (opcional) y añadir %MAVEN_HOME%\bin o la carpeta bin de Maven al PATH.
   - Verificar con: mvn -v

4. Abrir el proyecto en el IDE (Visual Studio Code / IntelliJ) o desde la terminal:
   - cd c:\Users\resta\Downloads\reto_tecnico\reto_tecnico

5. Configurar la URL base usada por las features:
   - Opción A (recomendada): crear `src/test/resources/karate-config.js` y definir baseUrl.
   - Opción B: pasar la URL como propiedad al ejecutar (ver sección "Ejecutar pruebas").

Ejemplo sugerido de `karate-config.js` (crear si no existe)
```javascript
// filepath: src/test/resources/karate-config.js
function() {
  var config = {};
  // Puede sobrescribirse con -DbaseUrl=...
  var base = java.lang.System.getProperty('baseUrl');
  config.baseUrl = base ? base : 'http://localhost:8080';
  return config;
}
```

Pasos detallados de instalación (resumen rápido)
1. Asegúrate de que Java 11 y Maven están instalados y en PATH.
2. Clona o copia el repositorio en tu máquina.
3. Crea o edita `src/test/resources/karate-config.js` para apuntar a tu entorno.
4. Ejecuta las pruebas con Maven (siguiente sección).

Cómo ejecutar las pruebas
- Ejecutar todo el suite:
  - mvn test

- Ejecutar un feature específico:
  - mvn test -Dkarate.options="src/test/resources/features/usuarios/put_usuario.feature"

- Ejecutar por tag:
  - mvn test -Dkarate.options="--tags @usuarios"

- Pasar la baseUrl sin editar archivos:
  - mvn test -DbaseUrl=http://mi-api:8080

- Ejecutar desde Visual Studio Code:
  - Abrir el proyecto y ejecutar la clase runner de JUnit que esté configurada para Karate (o usar la terminal integrada con los comandos Maven anteriores).

Salida y reportes
- Reportes HTML en `target/karate-reports/`.
  - Abrir `target/karate-reports/karate-summary.html` en el navegador después de la ejecución.
- Logs y resultados Surefire en `target/surefire-reports/`.

Solución de problemas comunes
- Error de conexión / connection refused:
  - Verificar que la API está corriendo en la URL/puerto configurado en `karate-config.js` o en la propiedad `-DbaseUrl`.
- Test fallan por datos duplicados:
  - Algunos escenarios crean recursos; borrar datos de prueba en el entorno o aislar tests.
- Problemas con versiones de Java:
  - Confirmar que Java 11 es la versión usada por Maven (echo %JAVA_HOME%).

Integración CI (breve)
- Añadir un job que ejecute `mvn test`.
- Publicar la carpeta `target/karate-reports` como artefacto del job para revisar los HTML.

Notas finales
- Revisar `pom.xml` si necesitas ajustar la versión de Karate o plugins.
- Para más detalles sobre ejecución y opciones, consultar la documentación oficial de Karate.