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
--     PAGE: 53
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
null;
end;
/
prompt --application/pages/delete_00053
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>53);
end;
/
prompt --application/pages/page_00053
begin
wwv_flow_imp_page.create_page(
 p_id=>53
,p_name=>'Actividad Diaria'
,p_alias=>'ACTIVIDAD-DIARIA'
,p_step_title=>'Actividad Diaria'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(20580962420946177889)
,p_protection_level=>'C'
,p_page_component_map=>'04'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26697495235186535502)
,p_plug_name=>unistr('Evoluci\00F3n Acumulada')
,p_static_id=>unistr('evoluci\00F3n-acumuladas')
,p_title=>unistr('Evoluci\00F3n Acumulada')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(26697495368421535503)
,p_region_id=>wwv_flow_imp.id(26697495235186535502)
,p_chart_type=>'lineWithArea'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(26697495484055535504)
,p_chart_id=>wwv_flow_imp.id(26697495368421535503)
,p_static_id=>'lecturas-acumuladas'
,p_seq=>10
,p_name=>'Lecturas Acumuladas'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH dias AS (',
'    SELECT TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE ''Europe/Madrid'' AS DATE))',
'           - (LEVEL - 1) AS fecha',
'      FROM dual',
'    CONNECT BY LEVEL <= NVL(TO_NUMBER(:P53_DIAS), 30)',
'),',
'lecturas_dia AS (',
'    SELECT TRUNC(',
'               CAST(',
'                   FROM_TZ(l.fecha_hora, ''UTC'') AT TIME ZONE ''Europe/Madrid''',
'                   AS DATE',
'               )',
'           ) AS fecha,',
'           COUNT(*) AS total_lecturas',
'      FROM lectura l',
'     GROUP BY TRUNC(',
'                  CAST(',
'                      FROM_TZ(l.fecha_hora, ''UTC'') AT TIME ZONE ''Europe/Madrid''',
'                      AS DATE',
'                  )',
'              )',
')',
'SELECT TO_CHAR(d.fecha, ''YYYY-MM-DD/YYYY'') AS dia,',
'       SUM(NVL(ld.total_lecturas, 0)) OVER (ORDER BY d.fecha) AS acumulado',
'  FROM dias d',
'  LEFT JOIN lecturas_dia ld ON ld.fecha = d.fecha',
' ORDER BY d.fecha ASC'))
,p_ajax_items_to_submit=>'P53_DIAS'
,p_items_value_column_name=>'ACUMULADO'
,p_items_label_column_name=>'DIA'
,p_line_style=>'solid'
,p_line_type=>'auto'
,p_marker_rendered=>'auto'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(26697495536793535505)
,p_chart_id=>wwv_flow_imp.id(26697495368421535503)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_title=>unistr('D\00EDa')
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(26697495630752535506)
,p_chart_id=>wwv_flow_imp.id(26697495368421535503)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_title=>'Total Acumulado'
,p_min=>0
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_step=>1
,p_position=>'auto'
,p_major_tick_rendered=>'off'
,p_min_step=>1
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18499399642118337345)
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18499399887493337347)
,p_plug_name=>unistr('Lecturas por D\00EDa')
,p_static_id=>unistr('lecturas-por-d\00EDa')
,p_title=>unistr('Lecturas por D\00EDa')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(18499399955716337348)
,p_region_id=>wwv_flow_imp.id(18499399887493337347)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(25417061532446483417)
,p_chart_id=>wwv_flow_imp.id(18499399955716337348)
,p_static_id=>'documentos-subidos'
,p_seq=>20
,p_name=>'Documentos Subidos'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH dias AS (',
'    SELECT TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE ''Europe/Madrid'' AS DATE))',
'           - (LEVEL - 1) AS fecha',
'      FROM dual',
'    CONNECT BY LEVEL <= NVL(TO_NUMBER(:P53_DIAS), 30)',
'),',
'subidas_dia AS (',
'    SELECT TRUNC(',
'               CAST(',
'                   FROM_TZ(CAST(doc.fecha_subida AS TIMESTAMP), ''UTC'') AT TIME ZONE ''Europe/Madrid''',
'                   AS DATE',
'               )',
'           ) AS fecha,',
'           COUNT(*) AS total_subidas',
'      FROM documento doc',
'     GROUP BY TRUNC(',
'                  CAST(',
'                      FROM_TZ(CAST(doc.fecha_subida AS TIMESTAMP), ''UTC'') AT TIME ZONE ''Europe/Madrid''',
'                      AS DATE',
'                  )',
'              )',
')',
'SELECT TO_CHAR(d.fecha, ''YYYY-MM-DD'') AS dia,',
'       NVL(sd.total_subidas, 0) AS total_subidas',
'  FROM dias d',
'  LEFT JOIN subidas_dia sd ON sd.fecha = d.fecha',
' ORDER BY d.fecha ASC',
''))
,p_ajax_items_to_submit=>'P53_DIAS'
,p_items_value_column_name=>'TOTAL_SUBIDAS'
,p_items_label_column_name=>'DIA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(18499400094189337349)
,p_chart_id=>wwv_flow_imp.id(18499399955716337348)
,p_static_id=>'lecturas-diarias'
,p_seq=>10
,p_name=>'Lecturas Diarias'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH dias AS (',
'    SELECT TRUNC(CAST(SYSTIMESTAMP AT TIME ZONE ''Europe/Madrid'' AS DATE))',
'           - (LEVEL - 1) AS fecha',
'      FROM dual',
'    CONNECT BY LEVEL <= NVL(TO_NUMBER(:P53_DIAS), 30)',
'),',
'lecturas_dia AS (',
'    SELECT TRUNC(',
'               CAST(',
'                   FROM_TZ(l.fecha_hora, ''UTC'') AT TIME ZONE ''Europe/Madrid''',
'                   AS DATE',
'               )',
'           ) AS fecha,',
'           COUNT(*) AS total_lecturas',
'      FROM lectura l',
'     GROUP BY TRUNC(',
'                  CAST(',
'                      FROM_TZ(l.fecha_hora, ''UTC'') AT TIME ZONE ''Europe/Madrid''',
'                      AS DATE',
'                  )',
'              )',
')',
'SELECT TO_CHAR(d.fecha, ''YYYY-MM-DD'') AS dia,',
'       NVL(ld.total_lecturas, 0) AS total_lecturas',
'  FROM dias d',
'  LEFT JOIN lecturas_dia ld ON ld.fecha = d.fecha',
' ORDER BY d.fecha ASC'))
,p_ajax_items_to_submit=>'P53_DIAS'
,p_items_value_column_name=>'TOTAL_LECTURAS'
,p_items_label_column_name=>'DIA'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(18499400169415337350)
,p_chart_id=>wwv_flow_imp.id(18499399955716337348)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_title=>unistr('D\00EDa')
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_step=>1
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(26697495104800535501)
,p_chart_id=>wwv_flow_imp.id(18499399955716337348)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_title=>'Lecturas'
,p_min=>0
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_step=>1
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_min_step=>1
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18499399786902337346)
,p_name=>'P53_DIAS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18499399642118337345)
,p_item_default=>'30'
,p_prompt=>'Periodo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:\00DAltimos 7 d\00EDas ;7,\00DAltimos 14 d\00EDas ;14,\00DAltimos 30 d\00EDas ;30,\00DAltimos 60 d\00EDas ;60,\00DAltimos 90 d\00EDas ;90')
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
