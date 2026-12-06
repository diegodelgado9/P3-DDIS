-- ============================================================================
-- SUBSISTEMA 4: ORGANIZACIÓN, CATEGORÍAS Y BÚSQUEDA (Daniel Torres)
-- ============================================================================

-- RS 4.1: Unicidad de nombre de categoría y etiqueta
-- (Ya aplicadas en el esquema común: UK_CATEGORIA_NOMBRE / PK_ETIQUETA)

-- RS 4.3: Tipos de documento base obligatorios y matriz de permisos por rol
MERGE INTO TIPODOC t
USING (
    SELECT 'TIP-01' AS CODIGO_TIPO, 'Actas del Consejo' AS NOMBRE_TIPO,
           'Administrador' AS PERMISOS_ESCRITURA, 'Global' AS PERMISOS_VISUALIZACION FROM DUAL
    UNION ALL
    SELECT 'TIP-02', 'Actas de Comisiones', 'Administrador', 'Administrador' FROM DUAL
    UNION ALL
    SELECT 'TIP-03', 'Actas de Administración', 'Administrador', 'Administrador:Becario' FROM DUAL
) src
ON (UPPER(t.NOMBRE_TIPO) = UPPER(src.NOMBRE_TIPO))
WHEN MATCHED THEN
    UPDATE SET t.PERMISOS_ESCRITURA = src.PERMISOS_ESCRITURA,
               t.PERMISOS_VISUALIZACION = src.PERMISOS_VISUALIZACION
WHEN NOT MATCHED THEN
    INSERT (CODIGO_TIPO, NOMBRE_TIPO, PERMISOS_ESCRITURA, PERMISOS_VISUALIZACION)
    VALUES (src.CODIGO_TIPO, src.NOMBRE_TIPO, src.PERMISOS_ESCRITURA, src.PERMISOS_VISUALIZACION);

COMMIT;
