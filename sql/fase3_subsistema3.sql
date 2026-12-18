-- =====================================================================
-- DocuGest - Fase 3 (Subsistema 3: Flujos de Revisión y Aprobación)
-- Responsable: Sergio Pelayo Ruiz Montañés
-- Requiere: tablas EMPLEADO, DOCUMENTO, COMENTARIO y los disparadores
--           TRG_VALIDAR_REVISOR y TRG_COMENTARIO_PUBLICADO ya creados.
-- Los procedimientos NO hacen COMMIT: lo hace APEX al terminar el proceso.
-- =====================================================================

-- ---------------------------------------------------------------------
-- HU 3.1  Solicitar revisión (Borrador/Rechazado -> Pendiente)
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE pr_solicitar_revision (
    p_codigo_doc      IN documento.codigo_doc%TYPE,
    p_dni_solicitante IN empleado.dni%TYPE
) IS
    v_estado documento.estado_doc%TYPE;
    v_autor  documento.dni_autor%TYPE;
    v_rol    empleado.rol%TYPE;
BEGIN
    SELECT estado_doc, dni_autor
      INTO v_estado, v_autor
      FROM documento
     WHERE codigo_doc = p_codigo_doc
       FOR UPDATE;                      -- bloquea la fila durante la transacción

    SELECT rol INTO v_rol FROM empleado WHERE dni = p_dni_solicitante;

    IF v_autor <> p_dni_solicitante AND v_rol <> 'Administrador' THEN
        RAISE_APPLICATION_ERROR(-20010,
            'Solo el autor o un Administrador puede solicitar la revisión.');
    END IF;

    IF v_estado NOT IN ('Borrador', 'Rechazado') THEN
        RAISE_APPLICATION_ERROR(-20011,
            'Solo se puede solicitar revisión de documentos en Borrador o Rechazado (estado actual: '
            || v_estado || ').');
    END IF;

    UPDATE documento
       SET estado_doc = 'Pendiente'
     WHERE codigo_doc = p_codigo_doc;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20012, 'El documento o el empleado indicado no existe.');
END pr_solicitar_revision;
/

-- ---------------------------------------------------------------------
-- HU 3.2  Evaluar documento (Pendiente -> Publicado / Rechazado)
-- El rol del revisor (RS 3.1) y el motivo obligatorio al rechazar los
-- comprueba el disparador TRG_VALIDAR_REVISOR.
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE pr_evaluar_documento (
    p_codigo_doc  IN documento.codigo_doc%TYPE,
    p_dni_revisor IN empleado.dni%TYPE,
    p_decision    IN VARCHAR2,                 -- 'Aprobado' o 'Rechazado'
    p_motivo      IN VARCHAR2 DEFAULT NULL
) IS
    v_estado documento.estado_doc%TYPE;
BEGIN
    SELECT estado_doc
      INTO v_estado
      FROM documento
     WHERE codigo_doc = p_codigo_doc
       FOR UPDATE;

    IF v_estado <> 'Pendiente' THEN
        RAISE_APPLICATION_ERROR(-20013,
            'Solo se pueden evaluar documentos Pendientes (estado actual: ' || v_estado || ').');
    END IF;

    IF p_decision NOT IN ('Aprobado', 'Rechazado') THEN
        RAISE_APPLICATION_ERROR(-20014, 'La decisión debe ser Aprobado o Rechazado.');
    END IF;

    UPDATE documento
       SET estado_doc      = CASE p_decision WHEN 'Aprobado' THEN 'Publicado' ELSE 'Rechazado' END,
           dni_revisor     = p_dni_revisor,
           decision        = p_decision,
           motivo_feedback = p_motivo
     WHERE codigo_doc = p_codigo_doc;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20012, 'El documento indicado no existe.');
END pr_evaluar_documento;
/

-- ---------------------------------------------------------------------
-- Disparador: solo se permiten las transiciones de estado válidas.
-- Borrador/Rechazado -> Pendiente
-- Pendiente -> Publicado (con revisor y decision 'Aprobado')
-- Pendiente -> Rechazado (con revisor y decision 'Rechazado')
-- cualquier estado -> Archivado (HU 2.4 y 5.4)
-- Archivado -> cualquier estado (desarchivar desde Ficha de Documento)
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_transicion_estado_doc
BEFORE UPDATE OF estado_doc ON documento
FOR EACH ROW
WHEN (OLD.estado_doc <> NEW.estado_doc)
DECLARE
    v_ok BOOLEAN := FALSE;
BEGIN
    IF :NEW.estado_doc = 'Archivado' THEN
        v_ok := TRUE;
    ELSIF :OLD.estado_doc = 'Archivado' THEN
        v_ok := TRUE;
    ELSIF :OLD.estado_doc IN ('Borrador', 'Rechazado') AND :NEW.estado_doc = 'Pendiente' THEN
        v_ok := TRUE;
    ELSIF :OLD.estado_doc = 'Pendiente' AND :NEW.estado_doc = 'Publicado' THEN
        v_ok := (:NEW.decision = 'Aprobado' AND :NEW.dni_revisor IS NOT NULL);
    ELSIF :OLD.estado_doc = 'Pendiente' AND :NEW.estado_doc = 'Rechazado' THEN
        v_ok := (:NEW.decision = 'Rechazado' AND :NEW.dni_revisor IS NOT NULL);
    END IF;

    IF NOT NVL(v_ok, FALSE) THEN
        RAISE_APPLICATION_ERROR(-20015,
            'Transición de estado no permitida: ' || :OLD.estado_doc || ' -> ' || :NEW.estado_doc);
    END IF;
END;
/
