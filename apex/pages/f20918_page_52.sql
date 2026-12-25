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
--     PAGE: 52
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
null;
end;
/
prompt --application/pages/delete_00052
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>52);
end;
/
prompt --application/pages/page_00052
begin
wwv_flow_imp_page.create_page(
 p_id=>52
,p_name=>'Documentos Obsoletos'
,p_alias=>'DOCUMENTOS-OBSOLETOS'
,p_step_title=>'Documentos Obsoletos'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(20580962420946177889)
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18499398963327337338)
,p_plug_name=>'Documentos Obsoletos'
,p_static_id=>'documentos-obsoletos'
,p_title=>'Documentos Obsoletos'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT d.codigo_doc,',
'       d.titulo,',
'       NVL(',
'           TO_CHAR(',
'               FROM_TZ(MAX(l.fecha_hora), ''UTC'') AT TIME ZONE ''Europe/Madrid'',',
'               ''DD/MM/YYYY HH24:MI:SS''',
'           ),',
'           ''Sin lecturas''',
'       ) AS ultima_lectura,',
'       CASE',
'           WHEN MAX(l.fecha_hora) IS NULL THEN NULL',
'           ELSE TRUNC(',
'               CAST(SYS_EXTRACT_UTC(SYSTIMESTAMP) AS DATE)',
'               - CAST(MAX(l.fecha_hora) AS DATE)',
'           )',
'       END AS dias_sin_lectura,',
'       CASE',
'           WHEN MAX(l.fecha_hora) IS NULL THEN ''Nunca consultado''',
'           ELSE ''Sin uso reciente''',
'       END AS situacion',
'  FROM documento d',
'  LEFT JOIN lectura l ON l.codigo_doc = d.codigo_doc',
' WHERE d.estado_doc = ''Publicado''',
' GROUP BY d.codigo_doc, d.titulo',
'HAVING MAX(l.fecha_hora) IS NULL',
'    OR MAX(l.fecha_hora) < (',
'           SYS_EXTRACT_UTC(SYSTIMESTAMP)',
'           - NUMTODSINTERVAL(NVL(TO_NUMBER(:P52_DIAS), 365), ''DAY'')',
'       )',
' ORDER BY MAX(l.fecha_hora) ASC NULLS FIRST, d.codigo_doc',
''))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P52_DIAS'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'MILLIMETERS'
,p_prn_paper_size=>'A4'
,p_prn_width=>297
,p_prn_height=>210
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Documentos Obsoletos'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(18499399050900337339)
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>18499399050900337339
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18499399143827337340)
,p_db_column_name=>'CODIGO_DOC'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>unistr('C\00F3digo Doc')
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18499399425814337343)
,p_db_column_name=>'DIAS_SIN_LECTURA'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>unistr('D\00EDas Sin Lectura')
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18499399573978337344)
,p_db_column_name=>'SITUACION'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>unistr('Situaci\00F3n')
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18499399294751337341)
,p_db_column_name=>'TITULO'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>unistr('T\00EDtulo')
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18499399369190337342)
,p_db_column_name=>'ULTIMA_LECTURA'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>unistr('\00DAltima Lectura')
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(26692249708191045237)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'CODIGO_DOC:TITULO:ULTIMA_LECTURA:DIAS_SIN_LECTURA:SITUACION'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18499398749727337336)
,p_plug_name=>'Filtro'
,p_static_id=>'filtro'
,p_title=>'Filtro'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18499398861701337337)
,p_name=>'P52_DIAS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18499398749727337336)
,p_item_default=>'365'
,p_prompt=>unistr('Sin lecturas en los \00FAltimos')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:30 d\00EDas;30,60 d\00EDas;60,90 d\00EDas;90,180 d\00EDas;180,365 d\00EDas;365')
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_warn_on_unsaved_changes=>'I'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'page_action_on_selection', 'SUBMIT')).to_clob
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
