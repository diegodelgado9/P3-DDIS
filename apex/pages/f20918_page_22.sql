prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>20496103253283356824
,p_default_application_id=>20918
,p_default_id_offset=>0
,p_default_owner=>'WKSP_P3DDSIDSADS'
);
end;
/
 
prompt APPLICATION 20918 - DocuGuest
--
-- Application Export:
--   Application:     20918
--   Name:            DocuGuest
--   Exported By:     ADRIIJMNZ08@GMAIL.COM
--   Flashback:       0
--   Export Type:     Page Export
--   Manifest
--     PAGE: 22
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
null;
end;
/
prompt --application/pages/delete_00022
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>22);
end;
/
prompt --application/pages/page_00022
begin
wwv_flow_imp_page.create_page(
 p_id=>22
,p_name=>'Ficha de Documento'
,p_alias=>'FICHA-DE-DOCUMENTO'
,p_step_title=>'Ficha de Documento'
,p_reload_on_submit=>'A'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(21154052376307355923)
,p_plug_name=>unistr('Comentarios P\00FAblicos')
,p_static_id=>unistr('comentarios-p\00FAblicos')
,p_title=>unistr('Comentarios P\00FAblicos')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>unistr('<p>Espacio reservado para la regi\00F3n de comentarios (Subsistema 3).</p>')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(21154050650985355906)
,p_name=>'Datos del Documento'
,p_static_id=>'datos-del-documento'
,p_title=>'Datos del Documento'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT d.codigo_doc,',
'       d.titulo,',
'       d.estado_doc AS estado,',
'       c.nombre_cat AS categoria,',
'       t.nombre_tipo AS tipo,',
'       e.nombre || '' '' || e.apellidos AS autor,',
'       d.fecha_subida,',
'       (SELECT LISTAGG(de.nombre_etiqueta, '', '') WITHIN GROUP (ORDER BY de.nombre_etiqueta)',
'          FROM documento_etiqueta de',
'         WHERE de.codigo_doc = d.codigo_doc) AS etiquetas',
'  FROM documento d',
'  LEFT JOIN categoria c ON c.codigo_cat = d.codigo_cat',
'  LEFT JOIN tipodoc t   ON t.codigo_tipo = d.codigo_tipo',
'  JOIN empleado e       ON e.dni = d.dni_autor',
' WHERE d.codigo_doc = :P22_CODIGO_DOC'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154051299780355912)
,p_query_column_id=>6
,p_column_alias=>'AUTOR'
,p_column_display_sequence=>60
,p_column_heading=>'Autor'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154051057630355910)
,p_query_column_id=>4
,p_column_alias=>'CATEGORIA'
,p_column_display_sequence=>40
,p_column_heading=>'Categoria'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154050705185355907)
,p_query_column_id=>1
,p_column_alias=>'CODIGO_DOC'
,p_column_display_sequence=>10
,p_column_heading=>'Codigo Doc'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154050940619355909)
,p_query_column_id=>3
,p_column_alias=>'ESTADO'
,p_column_display_sequence=>30
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154051469712355914)
,p_query_column_id=>8
,p_column_alias=>'ETIQUETAS'
,p_column_display_sequence=>80
,p_column_heading=>'Etiquetas'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154051394854355913)
,p_query_column_id=>7
,p_column_alias=>'FECHA_SUBIDA'
,p_column_display_sequence=>70
,p_column_heading=>'Fecha Subida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154051133075355911)
,p_query_column_id=>5
,p_column_alias=>'TIPO'
,p_column_display_sequence=>50
,p_column_heading=>'Tipo'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154050822019355908)
,p_query_column_id=>2
,p_column_alias=>'TITULO'
,p_column_display_sequence=>20
,p_column_heading=>'Titulo'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(21154051634145355916)
,p_name=>'Historial de Versiones'
,p_static_id=>'historial-de-versiones'
,p_title=>'Historial de Versiones'
,p_template=>4075786578761660127
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT v.num_version AS version,',
'       v.fecha_version AS fecha,',
'       e.nombre || '' '' || e.apellidos AS autor,',
'       v.resumen_cambios AS resumen_de_cambios,',
'       NVL(v.nombre_archivo, v.archivo_url) AS archivo',
'  FROM version v',
'  JOIN documento d ON d.codigo_doc = v.codigo_doc',
'  JOIN empleado e  ON e.dni = d.dni_autor',
' WHERE v.codigo_doc = :P22_CODIGO_DOC',
' ORDER BY v.id_version DESC'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154052138134355921)
,p_query_column_id=>5
,p_column_alias=>'ARCHIVO'
,p_column_display_sequence=>50
,p_column_heading=>'Archivo'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154051920777355919)
,p_query_column_id=>3
,p_column_alias=>'AUTOR'
,p_column_display_sequence=>30
,p_column_heading=>'Autor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154051896259355918)
,p_query_column_id=>2
,p_column_alias=>'FECHA'
,p_column_display_sequence=>20
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154052002517355920)
,p_query_column_id=>4
,p_column_alias=>'RESUMEN_DE_CAMBIOS'
,p_column_display_sequence=>40
,p_column_heading=>'Resumen De Cambios'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21154051773914355917)
,p_query_column_id=>1
,p_column_alias=>'VERSION'
,p_column_display_sequence=>10
,p_column_heading=>'Version'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(21159763419031169264)
,p_plug_name=>unistr('Ruta de Navegaci\00F3n')
,p_static_id=>unistr('ruta-de-navegaci\00F3n')
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(20577161546557389821)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(21154052690283355926)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(21154050650985355906)
,p_button_name=>'ARCHIVAR'
,p_static_id=>'archivar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Archivar Documento'
,p_button_position=>'DELETE'
,p_confirm_message=>unistr('\00BFSeguro que deseas archivar este documento? No se borrar\00E1, pero pasar\00E1 a estado Archivado.')
,p_security_scheme=>wwv_flow_imp.id(20580962420946177889)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(21154052450297355924)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(21154050650985355906)
,p_button_name=>'DESCARGAR'
,p_static_id=>'descargar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Descargar \00FAltima versi\00F3n')
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(21154053756439355937)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(21154051634145355916)
,p_button_name=>'NUEVA_VERSION'
,p_static_id=>'nueva-version'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Subir Nueva Versi\00F3n')
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:23:&SESSION.::&DEBUG.:23:P23_CODIGO_DOC:&P22_CODIGO_DOC.'
,p_warn_on_unsaved_changes=>null
,p_security_scheme=>wwv_flow_imp.id(20581149472150489759)
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21154051530516355915)
,p_name=>'P22_CODIGO_DOC'
,p_item_sequence=>20
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(21154053807182355938)
,p_name=>'Refrescar historial'
,p_static_id=>'refrescar-historial'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(21154053756439355937)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(21154053966264355939)
,p_event_id=>wwv_flow_imp.id(21154053807182355938)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(21154051634145355916)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(21154052810301355928)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Archivar Documento'
,p_static_id=>'archivar-documento'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    pkg_repositorio.archivar_documento(',
'        p_codigo_doc  => :P22_CODIGO_DOC,',
'        p_dni_usuario => :F_USER_DNI',
'    );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(21154052690283355926)
,p_process_success_message=>'Documento archivado correctamente.'
,p_internal_uid=>21154052810301355928
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(21154052778204355927)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Descargar \00DAltima Versi\00F3n')
,p_static_id=>unistr('descargar-\00FAltima-versi\00F3n')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_blob     version.archivo_blob%TYPE;',
'    v_filename version.nombre_archivo%TYPE;',
'    v_mime     version.mime_type%TYPE;',
'    v_url      version.archivo_url%TYPE;',
'BEGIN',
'    SELECT archivo_blob, nombre_archivo, mime_type, archivo_url',
'      INTO v_blob, v_filename, v_mime, v_url',
'      FROM version',
'     WHERE codigo_doc = :P22_CODIGO_DOC',
'     ORDER BY id_version DESC',
'     FETCH FIRST 1 ROW ONLY;',
'',
'    IF v_blob IS NOT NULL THEN',
'        sys.htp.init;',
'        sys.owa_util.mime_header(NVL(v_mime, ''application/octet-stream''), FALSE);',
'        sys.htp.p(''Content-length: '' || sys.dbms_lob.getlength(v_blob));',
'        sys.htp.p(''Content-Disposition: attachment; filename="'' || NVL(v_filename, ''documento.pdf'') || ''"'');',
'        sys.owa_util.http_header_close;',
'        sys.wpg_docload.download_file(v_blob);',
'        apex_application.stop_apex_engine;',
'    ELSIF v_url IS NOT NULL THEN',
'        apex_util.redirect_url(p_url => v_url);',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(21154052450297355924)
,p_internal_uid=>21154052778204355927
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
