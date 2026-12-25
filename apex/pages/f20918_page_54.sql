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
--     PAGE: 54
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
null;
end;
/
prompt --application/pages/delete_00054
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>54);
end;
/
prompt --application/pages/page_00054
begin
wwv_flow_imp_page.create_page(
 p_id=>54
,p_name=>unistr('Panel Mensual de Estad\00EDsticas')
,p_alias=>unistr('PANEL-MENSUAL-DE-ESTAD\00CDSTICAS')
,p_step_title=>unistr('Panel Mensual de Estad\00EDsticas')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(20580962420946177889)
,p_protection_level=>'C'
,p_page_component_map=>'04'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25417061961087483421)
,p_plug_name=>'Nuevo'
,p_static_id=>'nuevo'
,p_title=>'Rendimiento Documental Mensual'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM lectura',
'HAVING COUNT(DISTINCT TRUNC(CAST(fecha_hora AS DATE))) >= 30'))
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(25417062041960483422)
,p_region_id=>wwv_flow_imp.id(25417061961087483421)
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
 p_id=>wwv_flow_imp.id(25417062435822483426)
,p_chart_id=>wwv_flow_imp.id(25417062041960483422)
,p_static_id=>unistr('30-d\00EDas-anteriores')
,p_seq=>20
,p_name=>unistr('30 d\00EDas anteriores')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''1. Pre-Average'' AS parametro, ROUND(COUNT(*) / 10, 2) AS valor',
'  FROM lectura',
' WHERE CAST(fecha_hora AS DATE) >= TRUNC(SYSDATE) - 60',
'   AND CAST(fecha_hora AS DATE) <  TRUNC(SYSDATE) - 50',
'UNION ALL',
'SELECT ''2. Mid-Average'', ROUND(COUNT(*) / 10, 2)',
'  FROM lectura',
' WHERE CAST(fecha_hora AS DATE) >= TRUNC(SYSDATE) - 50',
'   AND CAST(fecha_hora AS DATE) <  TRUNC(SYSDATE) - 40',
'UNION ALL',
'SELECT ''3. Post-Average'', ROUND(COUNT(*) / 10, 2)',
'  FROM lectura',
' WHERE CAST(fecha_hora AS DATE) >= TRUNC(SYSDATE) - 40',
'   AND CAST(fecha_hora AS DATE) <  TRUNC(SYSDATE) - 30',
'UNION ALL',
'SELECT ''4. Docs Subidos'', COUNT(*)',
'  FROM documento',
' WHERE fecha_subida >= TRUNC(SYSDATE) - 60',
'   AND fecha_subida <  TRUNC(SYSDATE) - 30',
'UNION ALL',
'SELECT ''5. Versiones'', COUNT(*)',
'  FROM version',
' WHERE fecha_version >= TRUNC(SYSDATE) - 60',
'   AND fecha_version <  TRUNC(SYSDATE) - 30',
''))
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'PARAMETRO'
,p_color=>'#9ca3af'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(25417062187488483423)
,p_chart_id=>wwv_flow_imp.id(25417062041960483422)
,p_static_id=>unistr('\00FAltimos-30-d\00EDas')
,p_seq=>10
,p_name=>unistr('\00DAltimos 30 d\00EDas')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''1. Pre-Average'' AS parametro, ROUND(COUNT(*) / 10, 2) AS valor',
'  FROM lectura',
' WHERE CAST(fecha_hora AS DATE) >= TRUNC(SYSDATE) - 30',
'   AND CAST(fecha_hora AS DATE) <  TRUNC(SYSDATE) - 20',
'UNION ALL',
'SELECT ''2. Mid-Average'', ROUND(COUNT(*) / 10, 2)',
'  FROM lectura',
' WHERE CAST(fecha_hora AS DATE) >= TRUNC(SYSDATE) - 20',
'   AND CAST(fecha_hora AS DATE) <  TRUNC(SYSDATE) - 10',
'UNION ALL',
'SELECT ''3. Post-Average'', ROUND(COUNT(*) / 10, 2)',
'  FROM lectura',
' WHERE CAST(fecha_hora AS DATE) >= TRUNC(SYSDATE) - 10',
'   AND CAST(fecha_hora AS DATE) <= TRUNC(SYSDATE) + 1',
'UNION ALL',
'SELECT ''4. Docs Subidos'', COUNT(*)',
'  FROM documento',
' WHERE fecha_subida >= TRUNC(SYSDATE) - 30',
'UNION ALL',
'SELECT ''5. Versiones'', COUNT(*)',
'  FROM version',
' WHERE fecha_version >= TRUNC(SYSDATE) - 30',
''))
,p_items_value_column_name=>'VALOR'
,p_items_label_column_name=>'PARAMETRO'
,p_color=>'#2563eb'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_display_when_cond_type=>'EXISTS'
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM lectura',
'HAVING COUNT(DISTINCT TRUNC(CAST(fecha_hora AS DATE))) >= 60',
''))
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(25417062224574483424)
,p_chart_id=>wwv_flow_imp.id(25417062041960483422)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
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
 p_id=>wwv_flow_imp.id(25417062325701483425)
,p_chart_id=>wwv_flow_imp.id(25417062041960483422)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(27123775875613954619)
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
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25417061793452483419)
,p_name=>unistr('Bloqueo 30 d\00EDas')
,p_static_id=>unistr('bloqueo-60-d\00EDas')
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
,p_display_when_type=>'NOT_EXISTS'
,p_display_when_cond=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM lectura',
'HAVING COUNT(DISTINCT TRUNC(CAST(fecha_hora AS DATE))) >= 30',
''))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25417061818930483420)
,p_event_id=>wwv_flow_imp.id(25417061793452483419)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'apex.message.alert(',
    unistr('    ''tienes que registrar datos 30 d\00EDas para poder cargar tus estad\00EDsticas'','),
    '    function() {',
    '        if (window.history.length > 1) {',
    '            window.history.back();',
    '        } else {',
    '            apex.navigation.redirect(''&APP_HOME_URL.'');',
    '        }',
    '    }',
    ');',
    '')))).to_clob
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
