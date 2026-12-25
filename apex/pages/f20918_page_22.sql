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
--   Exported By:     DIEGODELGADOP09@GMAIL.COM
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
 p_id=>wwv_flow_imp.id(22370871618321219242)
,p_plug_name=>unistr('A\00F1adir comentario')
,p_static_id=>unistr('a\00F1adir-comentario')
,p_title=>unistr('A\00F1adir comentario')
,p_parent_plug_id=>wwv_flow_imp.id(21154052376307355923)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM documento WHERE codigo_doc = :P22_CODIGO_DOC AND estado_doc = ''Publicado'''
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(22370871168551219237)
,p_name=>'Comentarios'
,p_static_id=>'comentarios'
,p_title=>'Comentarios'
,p_parent_plug_id=>wwv_flow_imp.id(21154052376307355923)
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT c.fecha_comentario AS "Fecha",',
'       e.nombre || '' '' || e.apellidos AS "Autor",',
'       CASE e.rol',
'         WHEN ''Revisor''       THEN ''<strong>Revisor</strong>''',
'         WHEN ''Administrador'' THEN ''<strong>Administrador</strong>''',
'         ELSE e.rol END AS "Rol",',
'       c.texto AS "Comentario"',
'  FROM comentario c JOIN empleado e ON e.dni = c.dni_autor',
' WHERE c.codigo_doc = :P22_CODIGO_DOC',
' ORDER BY c.fecha_comentario DESC'))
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
 p_id=>wwv_flow_imp.id(22370871388954219239)
,p_query_column_id=>2
,p_column_alias=>'Autor'
,p_column_display_sequence=>20
,p_column_heading=>'Autor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(22370871561378219241)
,p_query_column_id=>4
,p_column_alias=>'Comentario'
,p_column_display_sequence=>40
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(22370871209237219238)
,p_query_column_id=>1
,p_column_alias=>'Fecha'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(22370871492088219240)
,p_query_column_id=>3
,p_column_alias=>'Rol'
,p_column_display_sequence=>30
,p_column_heading=>'Rol'
,p_heading_alignment=>'LEFT'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(21154052376307355923)
,p_plug_name=>unistr('Comentarios P\00FAblicos')
,p_static_id=>unistr('comentarios-p\00FAblicos')
,p_title=>unistr('Comentarios P\00FAblicos')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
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
'       TO_CHAR(',
'           FROM_TZ(CAST(d.fecha_subida AS TIMESTAMP), ''UTC'') AT TIME ZONE ''Europe/Madrid'',',
'           ''DD/MM/YYYY HH24:MI''',
'       ) AS fecha_subida,',
'       TO_CHAR(',
'           FROM_TZ(',
'               CAST(',
'                   NVL(',
'                       (SELECT MAX(v.fecha_version)',
'                          FROM version v',
'                         WHERE v.codigo_doc = d.codigo_doc),',
'                       d.fecha_subida',
'                   ) AS TIMESTAMP',
'               ),',
'               ''UTC''',
'           ) AT TIME ZONE ''Europe/Madrid'',',
'           ''DD/MM/YYYY HH24:MI''',
'       ) AS ultima_actualizacion,',
'       (SELECT LISTAGG(de.nombre_etiqueta, '', '') WITHIN GROUP (ORDER BY de.nombre_etiqueta)',
'          FROM documento_etiqueta de',
'         WHERE de.codigo_doc = d.codigo_doc) AS etiquetas',
'  FROM documento d',
'  LEFT JOIN categoria c ON c.codigo_cat = d.codigo_cat',
'  LEFT JOIN tipodoc t   ON t.codigo_tipo = d.codigo_tipo',
'  JOIN empleado e       ON e.dni = d.dni_autor',
' WHERE d.codigo_doc = :P22_CODIGO_DOC',
''))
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
,p_query_column_id=>9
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
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25417061348541483415)
,p_query_column_id=>8
,p_column_alias=>'ULTIMA_ACTUALIZACION'
,p_column_display_sequence=>90
,p_column_heading=>'Ultima Actualizacion'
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
,p_display_sequence=>40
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
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(22370872152293219247)
,p_name=>unistr('Resultado de la Revisi\00F3n')
,p_static_id=>unistr('resultado-de-la-revisi\00F3n')
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT d.decision AS "Decisi\00F3n",'),
'       e.nombre || '' '' || e.apellidos AS "Revisor",',
'       d.motivo_feedback AS "Comentarios del revisor"',
'  FROM documento d LEFT JOIN empleado e ON e.dni = d.dni_revisor',
' WHERE d.codigo_doc = :P22_CODIGO_DOC'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 FROM documento',
' WHERE codigo_doc = :P22_CODIGO_DOC AND decision IS NOT NULL',
'   AND (dni_autor = :F_USER_DNI OR :F_USER_ROL IN (''Administrador'',''Revisor''))'))
,p_display_condition_type=>'EXISTS'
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
 p_id=>wwv_flow_imp.id(22370872423467219250)
,p_query_column_id=>3
,p_column_alias=>'Comentarios del revisor'
,p_column_display_sequence=>30
,p_column_heading=>'Comentarios Del Revisor'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(22370872219436219248)
,p_query_column_id=>1
,p_column_alias=>unistr('Decisi\00F3n')
,p_column_display_sequence=>10
,p_column_heading=>unistr('Decisi\00F3n')
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(22370872311547219249)
,p_query_column_id=>2
,p_column_alias=>'Revisor'
,p_column_display_sequence=>20
,p_column_heading=>'Revisor'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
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
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM DOCUMENTO',
' WHERE CODIGO_DOC = :P22_CODIGO_DOC',
'   AND ESTADO_DOC != ''Archivado'''))
,p_button_condition_type=>'EXISTS'
,p_security_scheme=>wwv_flow_imp.id(20580962420946177889)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(22370871913121219245)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(22370871618321219242)
,p_button_name=>unistr('A\00D1ADIR_COMENTARIO')
,p_static_id=>unistr('a\00F1adir-comentario')
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('A\00F1adir comentario')
,p_icon_css_classes=>'fa-comment'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(17869108495189432639)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(21154050650985355906)
,p_button_name=>'DESARCHIVAR_DOC'
,p_static_id=>'desarchivar-doc'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Desarchivar Documento'
,p_button_position=>'DELETE'
,p_confirm_message=>unistr('\00BFSeguro que quieres desarchivar este documento?')
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM DOCUMENTO',
' WHERE CODIGO_DOC = :P22_CODIGO_DOC',
'   AND ESTADO_DOC = ''Archivado'''))
,p_button_condition_type=>'EXISTS'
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
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(22370870933760219235)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(21154050650985355906)
,p_button_name=>'SOLICITAR_REVISION'
,p_static_id=>'solicitar-revision'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>unistr('Solicitar revisi\00F3n')
,p_button_position=>'CHANGE'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 FROM documento',
' WHERE codigo_doc = :P22_CODIGO_DOC',
'   AND estado_doc IN (''Borrador'',''Rechazado'')',
'   AND (dni_autor = :F_USER_DNI OR :F_USER_ROL = ''Administrador'')'))
,p_button_condition_type=>'EXISTS'
,p_icon_css_classes=>'fa-paper-plane'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21154051530516355915)
,p_name=>'P22_CODIGO_DOC'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(22370871808649219244)
,p_name=>'P22_NUEVO_COMENTARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(22370871618321219242)
,p_prompt=>'Tu comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(23433852585667669004)
,p_validation_name=>unistr('Comentario no vac\00EDo')
,p_static_id=>unistr('comentario-no-vac\00EDo')
,p_validation_sequence=>10
,p_validation=>'P22_NUEVO_COMENTARIO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Escribe un comentario antes de enviar.'
,p_when_button_pressed=>wwv_flow_imp.id(22370871913121219245)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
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
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25417061478623483416)
,p_event_id=>wwv_flow_imp.id(21154053807182355938)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh_1'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(21154050650985355906)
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
 p_id=>wwv_flow_imp.id(23433852426482669003)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('A\00F1adir comentario')
,p_static_id=>unistr('a\00F1adir-comentario')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'INSERT INTO comentario (codigo_doc, dni_autor, texto)',
'VALUES (:P22_CODIGO_DOC, :F_USER_DNI, TRIM(:P22_NUEVO_COMENTARIO));',
':P22_NUEVO_COMENTARIO := NULL;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(22370871913121219245)
,p_process_success_message=>unistr('Comentario a\00F1adido.')
,p_internal_uid=>23433852426482669003
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(17869108577378432640)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Desarchivar Documento'
,p_static_id=>'desarchivar-documento'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE DOCUMENTO',
'   SET ESTADO_DOC = CASE ',
'                      WHEN DECISION = ''Aprobado'' THEN ''Publicado''',
'                      WHEN DECISION = ''Rechazado'' THEN ''Rechazado''',
'                      ELSE ''Borrador''',
'                    END',
' WHERE CODIGO_DOC = :P22_CODIGO_DOC;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(17869108495189432639)
,p_process_success_message=>'Documento desarchivado correctamente.'
,p_internal_uid=>17869108577378432640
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
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25417061644791483418)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Registrar Lectura Silenciosa'
,p_static_id=>'registrar-lectura-silenciosa'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_dni empleado.dni%TYPE;',
'BEGIN',
'    IF :P22_CODIGO_DOC IS NOT NULL THEN',
'        SELECT dni',
'          INTO v_dni',
'          FROM empleado',
'         WHERE UPPER(correo) = UPPER(:APP_USER);',
'',
'        INSERT INTO lectura (dni_lector, codigo_doc, fecha_hora)',
'        VALUES (v_dni, :P22_CODIGO_DOC, SYSTIMESTAMP);',
'    END IF;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        NULL;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>25417061644791483418
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(22370871078511219236)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Solicitar revisi\00F3n')
,p_static_id=>unistr('solicitar-revisi\00F3n')
,p_process_sql_clob=>'pr_solicitar_revision(:P22_CODIGO_DOC, :F_USER_DNI);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(22370870933760219235)
,p_process_success_message=>unistr('Documento enviado a revisi\00F3n.')
,p_internal_uid=>22370871078511219236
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
