-- ============================================================
-- 1. DISPARADORES DEL SUBSISTEMA 2 (REPOSITORIO Y VERSIONES)
-- ============================================================

-- Impide crear un documento si el rol del autor no tiene permiso de escritura en ese TIPODOC (FNBC)
CREATE OR REPLACE TRIGGER trg_validar_escritura_doc
BEFORE INSERT ON documento
FOR EACH ROW
DECLARE
    v_rol            empleado.rol%TYPE;
    v_puede_escribir NUMBER;
BEGIN
    SELECT rol INTO v_rol
      FROM empleado
     WHERE dni = :NEW.dni_autor;

    IF :NEW.codigo_tipo IS NOT NULL THEN
        SELECT COUNT(*)
          INTO v_puede_escribir
          FROM tipodoc_permiso
         WHERE codigo_tipo = :NEW.codigo_tipo
           AND rol = v_rol
           AND puede_escribir = 'S';

        IF v_puede_escribir = 0 THEN
            RAISE_APPLICATION_ERROR(-20004, 'Tu rol (' || v_rol || ') no tiene permisos de escritura para este tipo de documento.');
        END IF;
    END IF;
END;
/

-- Impide añadir versiones a documentos Archivados y exige BLOB o URL
CREATE OR REPLACE TRIGGER trg_control_version
BEFORE INSERT ON version
FOR EACH ROW
DECLARE
    v_estado documento.estado_doc%TYPE;
BEGIN
    SELECT estado_doc INTO v_estado
      FROM documento
     WHERE codigo_doc = :NEW.codigo_doc;

    IF v_estado = 'Archivado' THEN
        RAISE_APPLICATION_ERROR(-20005, 'No se pueden subir nuevas versiones a un documento archivado.');
    END IF;

    IF :NEW.archivo_blob IS NULL AND TRIM(:NEW.archivo_url) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20006, 'Debes adjuntar un archivo o indicar una URL válida.');
    END IF;
END;
/

-- ============================================================
-- 2. PAQUETE PL/SQL DEL SUBSISTEMA 2 (TRANSACCIONES)
-- ============================================================

CREATE OR REPLACE PACKAGE pkg_repositorio AS

    -- HU 2.1: Crea documento en estado Borrador + versión 1.0 + etiquetas (separadas por ':')
    PROCEDURE crear_documento (
        p_codigo_doc      IN VARCHAR2,
        p_titulo          IN VARCHAR2,
        p_dni_autor       IN VARCHAR2,
        p_codigo_cat      IN NUMBER,
        p_codigo_tipo     IN NUMBER,
        p_etiquetas       IN VARCHAR2 DEFAULT NULL,
        p_resumen_cambios IN VARCHAR2 DEFAULT 'Versión inicial',
        p_archivo_url     IN VARCHAR2 DEFAULT NULL,
        p_archivo_blob    IN BLOB     DEFAULT NULL,
        p_nombre_archivo  IN VARCHAR2 DEFAULT NULL,
        p_mime_type       IN VARCHAR2 DEFAULT NULL
    );

    -- HU 2.3: Calcula la siguiente versión (1.0 -> 1.1 -> 1.2...) e inserta la nueva fila
    PROCEDURE subir_nueva_version (
        p_codigo_doc      IN VARCHAR2,
        p_resumen_cambios IN VARCHAR2,
        p_archivo_url     IN VARCHAR2 DEFAULT NULL,
        p_archivo_blob    IN BLOB     DEFAULT NULL,
        p_nombre_archivo  IN VARCHAR2 DEFAULT NULL,
        p_mime_type       IN VARCHAR2 DEFAULT NULL
    );

    -- HU 2.4: Archivado lógico (solo Administrador)
    PROCEDURE archivar_documento (
        p_codigo_doc  IN VARCHAR2,
        p_dni_usuario IN VARCHAR2
    );

END pkg_repositorio;
/

CREATE OR REPLACE PACKAGE BODY pkg_repositorio AS

    PROCEDURE crear_documento (
        p_codigo_doc      IN VARCHAR2,
        p_titulo          IN VARCHAR2,
        p_dni_autor       IN VARCHAR2,
        p_codigo_cat      IN NUMBER,
        p_codigo_tipo     IN NUMBER,
        p_etiquetas       IN VARCHAR2 DEFAULT NULL,
        p_resumen_cambios IN VARCHAR2 DEFAULT 'Versión inicial',
        p_archivo_url     IN VARCHAR2 DEFAULT NULL,
        p_archivo_blob    IN BLOB     DEFAULT NULL,
        p_nombre_archivo  IN VARCHAR2 DEFAULT NULL,
        p_mime_type       IN VARCHAR2 DEFAULT NULL
    ) IS
        v_etiqueta VARCHAR2(30);
        v_i        PLS_INTEGER := 1;
    BEGIN
        -- 1. Insertar cabecera del documento
        INSERT INTO documento (
            codigo_doc, titulo, fecha_subida, estado_doc,
            dni_autor, codigo_cat, codigo_tipo
        ) VALUES (
            UPPER(TRIM(p_codigo_doc)), TRIM(p_titulo), SYSDATE, 'Borrador',
            p_dni_autor, p_codigo_cat, p_codigo_tipo
        );

        -- 2. Insertar versión inicial 1.0
        INSERT INTO version (
            codigo_doc, num_version, fecha_version, resumen_cambios,
            archivo_url, archivo_blob, nombre_archivo, mime_type
        ) VALUES (
            UPPER(TRIM(p_codigo_doc)), '1.0', SYSDATE, NVL(TRIM(p_resumen_cambios), 'Versión inicial'),
            TRIM(p_archivo_url), p_archivo_blob, p_nombre_archivo, p_mime_type
        );

        -- 3. Insertar etiquetas seleccionadas (APEX devuelve los valores múltiples separados por ':')
        IF p_etiquetas IS NOT NULL THEN
            LOOP
                v_etiqueta := REGEXP_SUBSTR(p_etiquetas, '[^:]+', 1, v_i);
                EXIT WHEN v_etiqueta IS NULL;

                INSERT INTO documento_etiqueta (codigo_doc, nombre_etiqueta)
                VALUES (UPPER(TRIM(p_codigo_doc)), TRIM(v_etiqueta));

                v_i := v_i + 1;
            END LOOP;
        END IF;

    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            RAISE_APPLICATION_ERROR(-20007, 'Ya existe un documento con el código ' || UPPER(TRIM(p_codigo_doc)) || '.');
    END crear_documento;


    PROCEDURE subir_nueva_version (
        p_codigo_doc      IN VARCHAR2,
        p_resumen_cambios IN VARCHAR2,
        p_archivo_url     IN VARCHAR2 DEFAULT NULL,
        p_archivo_blob    IN BLOB     DEFAULT NULL,
        p_nombre_archivo  IN VARCHAR2 DEFAULT NULL,
        p_mime_type       IN VARCHAR2 DEFAULT NULL
    ) IS
        v_ultima_ver VARCHAR2(10);
        v_mayor      NUMBER;
        v_menor      NUMBER;
        v_nueva_ver  VARCHAR2(10);
    BEGIN
        -- Obtener la última versión real por orden de inserción (id_version)
        BEGIN
            SELECT num_version
              INTO v_ultima_ver
              FROM (
                  SELECT num_version
                    FROM version
                   WHERE codigo_doc = p_codigo_doc
                   ORDER BY id_version DESC
              )
             WHERE ROWNUM = 1;

            v_mayor := TO_NUMBER(SUBSTR(v_ultima_ver, 1, INSTR(v_ultima_ver, '.') - 1));
            v_menor := TO_NUMBER(SUBSTR(v_ultima_ver, INSTR(v_ultima_ver, '.') + 1)) + 1;
            v_nueva_ver := v_mayor || '.' || v_menor;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_nueva_ver := '1.0';
        END;

        INSERT INTO version (
            codigo_doc, num_version, fecha_version, resumen_cambios,
            archivo_url, archivo_blob, nombre_archivo, mime_type
        ) VALUES (
            p_codigo_doc, v_nueva_ver, SYSDATE, TRIM(p_resumen_cambios),
            TRIM(p_archivo_url), p_archivo_blob, p_nombre_archivo, p_mime_type
        );
    END subir_nueva_version;


    PROCEDURE archivar_documento (
        p_codigo_doc  IN VARCHAR2,
        p_dni_usuario IN VARCHAR2
    ) IS
        v_rol empleado.rol%TYPE;
    BEGIN
        SELECT rol INTO v_rol
          FROM empleado
         WHERE dni = p_dni_usuario;

        IF v_rol <> 'Administrador' THEN
            RAISE_APPLICATION_ERROR(-20008, 'Solo un Administrador puede archivar documentos.');
        END IF;

        UPDATE documento
           SET estado_doc = 'Archivado'
         WHERE codigo_doc = p_codigo_doc;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20009, 'No se encontró el documento ' || p_codigo_doc || '.');
        END IF;
    END archivar_documento;

END pkg_repositorio;
/

