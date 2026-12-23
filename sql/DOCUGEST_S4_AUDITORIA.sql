/* ============================================================================
 * Proyecto    : DocuGuest (App 20918 - Esquema WKSP_P3DDSIDSADS)
 * Módulo      : Fase 4 - Auditoría, Trazabilidad y Estadísticas (Páginas 50-53)
 * Archivo     : sql/DOCUGEST_S4_AUDITORIA.sql
 * Descripción : Paquete PL/SQL para registrar eventos de lectura/consulta de
 *               documentos en la tabla LECTURA de forma segura y desacoplada
 *               de la transacción principal.
 *
 * Dependencias:
 *   - Tabla LECTURA (definida en sql/DOCUGEST_BASE_DDL.sql) con las columnas:
 *       * DNI_LECTOR : FK al empleado que consulta el documento.
 *       * CODIGO_DOC : FK al documento consultado.
 *       * FECHA_HORA : TIMESTAMP sin zona horaria (almacenado en UTC).
 *
 * Notas técnicas para el equipo:
 *   - Transacción autónoma: el registro hace su propio COMMIT/ROLLBACK para no
 *     confirmar ni deshacer cambios pendientes de la página que lo invoca.
 *   - Zona horaria: SYSTIMESTAMP coincide con UTC en el entorno actual de
 *     Oracle APEX Cloud. Las páginas 50-53 convierten este valor a hora local
 *     ('Europe/Madrid') mediante FROM_TZ(fecha_hora, 'UTC') AT TIME ZONE
 *     'Europe/Madrid'. Si en el futuro se despliega en un servidor local con
 *     otra zona horaria, conviene cambiar SYSTIMESTAMP por
 *     SYS_EXTRACT_UTC(SYSTIMESTAMP).
 *   - Tolerancia a fallos: cualquier excepción se descarta para que un fallo
 *     de auditoría nunca bloquee el acceso o descarga de un documento.
 *
 * Ejemplo de uso (p. ej., HU 5.1 en la página 22 - Descarga / Consulta):
 *   PKG_AUDITORIA.REGISTRAR_LECTURA(
 *       p_dni     => :F_USER_DNI,
 *       p_cod_doc => v_codigo_doc   -- sustituir por el ítem/variable del doc
 *   );
 * ============================================================================ */

-------------------------------------------------------------------------------
-- ESPECIFICACIÓN DEL PAQUETE
-------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE PKG_AUDITORIA AS

    /**
     * Registra una nueva lectura de documento en la tabla LECTURA.
     *
     * @param p_dni     DNI del empleado lector (normalmente :F_USER_DNI).
     * @param p_cod_doc Código identificador del documento consultado.
     *
     * Comportamiento:
     *   - Si alguno de los dos parámetros es NULL, no inserta nada y sale sin error.
     *   - Ejecuta la inserción en una transacción autónoma independiente.
     *   - No propaga excepciones hacia el flujo principal de la aplicación.
     */
    PROCEDURE REGISTRAR_LECTURA(
        p_dni     IN VARCHAR2,
        p_cod_doc IN VARCHAR2
    );

END PKG_AUDITORIA;
/

-------------------------------------------------------------------------------
-- CUERPO DEL PAQUETE
-------------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE BODY PKG_AUDITORIA AS

    PROCEDURE REGISTRAR_LECTURA(
        p_dni     IN VARCHAR2,
        p_cod_doc IN VARCHAR2
    ) IS
        -- Aísla el INSERT de la transacción de quien llama al procedimiento
        -- (evita COMMIT implícitos sobre otras operaciones en curso).
        PRAGMA AUTONOMOUS_TRANSACTION;
    BEGIN
        -- Validación defensiva: evitar registros incompletos si falta sesión o código.
        IF p_dni IS NULL OR p_cod_doc IS NULL THEN
            RETURN;
        END IF;

        -- Inserta la lectura omitiendo la PK autogenerada y guardando la marca temporal.
        INSERT INTO LECTURA (DNI_LECTOR, CODIGO_DOC, FECHA_HORA)
        VALUES (p_dni, p_cod_doc, SYSTIMESTAMP);

        -- Obligatorio en una transacción autónoma antes de salir correctamente.
        COMMIT;

    EXCEPTION
        WHEN OTHERS THEN
            -- Revierte solo la transacción autónoma y silencia el fallo para no
            -- impedir que el usuario pueda ver o descargar el documento.
            -- Nota: si un DNI o código no existe (error FK), no quedará fila ni aviso.
            ROLLBACK;
            NULL;
    END REGISTRAR_LECTURA;

END PKG_AUDITORIA;
/
