Continúa el desarrollo en Oracle APEX de la aplicación **DocuGuest** (ID `20918`, esquema `WKSP_P3DDSIDSADS`) para la práctica DDSI (UGR).

### Qué ya está hecho y listo
- **Base de datos (`DOCUGEST_BASE_DDL.sql`):** creadas las 9 tablas (`EMPLEADO`, `CATEGORIA`, `TIPODOC`, `DOCUMENTO`, `VERSION`, `ETIQUETA`, `DOCUMENTO_ETIQUETA`, `COMENTARIO`, `LECTURA`) con sus restricciones, claves, disparadores (`trg_validar_revisor` y `trg_comentario_publicado`) y datos semilla (`admin@docugest.com`, `creador@docugest.com`, `revisor@docugest.com`, `lector@docugest.com` e `inactivo@docugest.com`, todos con clave `1234`).
- **Subsistema 1 (Identidad y Accesos — HU 1.1 y 1.2):** login personalizado `DOCUGEST_AUTH` (bloquea usuarios `Inactivo` según RS 1.3), variables de sesión `F_USER_DNI` y `F_USER_ROL`, esquemas de autorización `ES_ADMIN` (solo `Administrador`), `ES_CREADOR` (`Administrador` y `Creador`) y `ES_REVISOR` (`Administrador` y `Revisor`), menú lateral con las 6 secciones y gestión de empleados en Páginas 10 y 11 con refresco automático y baja lógica.

### Mi rol y lo que me toca ahora
Soy **Adrián Varela Jiménez**, responsable del **Subsistema 2: Repositorio y Control de Versiones** (HU 2.1, HU 2.2, HU 2.3 y HU 2.4, más RS 2.1).
- **Qué debo construir:** subida de nuevo documento (versión inicial `1.0`, estado `Borrador`, unicidad de `CODIGO_DOC` según RS 2.1) y nuevas versiones con resumen de cambios, descarga/visualización entregando la versión más reciente junto con su historial de versiones y comentarios públicos, y archivado lógico (`estado_doc = 'Archivado'`) sin borrar de la base de datos.
- **Seguridad y navegación:** proteger las páginas con `ES_CREADOR` (y `ES_ADMIN` donde aplique al archivar) y colgarlas en la sección **Repositorio Documental** del menú de navegación de la app `20918`.

Ayúdame paso a paso en el Page Designer de Oracle APEX (26.2.2) sin romper lo ya montado en la app `20918` ni en las tablas existentes.

