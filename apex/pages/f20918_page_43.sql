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
--     PAGE: 43
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
null;
end;
/
prompt --application/pages/delete_00043
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>43);
end;
/
prompt --application/pages/page_00043
begin
wwv_flow_imp_page.create_page(
 p_id=>43
,p_name=>'Buscador de Documentos'
,p_alias=>'BUSCADOR-DE-DOCUMENTOS'
,p_step_title=>'Buscador de Documentos'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2530071015796209513
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'22'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(21207912197060298224)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(21207915123379298269)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noPadding:t-ButtonRegion--noUI'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>'<div id="active_facets"></div>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(21207913160291298266)
,p_plug_name=>'Search'
,p_static_id=>'search'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_grid_column_span=>4
,p_plug_display_point=>'REGION_POSITION_02'
,p_plug_item_display_point=>'ABOVE'
,p_plug_source_type=>'NATIVE_FACETED_SEARCH'
,p_filtered_region_id=>wwv_flow_imp.id(21207913066548298266)
,p_landmark_label=>'Filters'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'batch_facet_search', 'N',
  'compact_numbers_threshold', '10000',
  'current_facets_selector', '#active_facets',
  'display_chart_for_top_n_values', '10',
  'show_charts', 'Y',
  'show_current_facets', 'E',
  'show_total_row_count', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21207914032493298268)
,p_name=>'P43_CATEGORIA'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(21207913160291298266)
,p_prompt=>'Categoria'
,p_source=>'CATEGORIA'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>true
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21207914861347298269)
,p_name=>'P43_ETIQUETAS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(21207913160291298266)
,p_prompt=>'Etiquetas'
,p_source=>'ETIQUETAS'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>true
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>','
,p_multi_value_trim_space=>false
,p_fc_filter_combination=>'OR'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21207913640175298267)
,p_name=>'P43_SEARCH'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(21207913160291298266)
,p_prompt=>'Search'
,p_source=>'CODIGO_DOC,TITULO,AUTOR,CATEGORIA,TIPO_DOCUMENTO,ETIQUETAS'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SEARCH'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'input_field', 'FACET',
  'search_type', 'ROW')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21207914426497298268)
,p_name=>'P43_TIPO_DOCUMENTO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(21207913160291298266)
,p_prompt=>'Tipo Documento'
,p_source=>'TIPO_DOCUMENTO'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>true
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(21207913066548298266)
,p_name=>'Search Results'
,p_static_id=>'search-results'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlight:t-Report--inline:t-Report--hideNoPagination'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT d.CODIGO_DOC,',
'       d.TITULO,',
'       e.NOMBRE || '' '' || e.APELLIDOS AS AUTOR,',
'       c.NOMBRE_CAT AS CATEGORIA,',
'       t.NOMBRE_TIPO AS TIPO_DOCUMENTO,',
'       d.FECHA_SUBIDA,',
'       (SELECT LISTAGG(de.NOMBRE_ETIQUETA, '', '') WITHIN GROUP (ORDER BY de.NOMBRE_ETIQUETA)',
'          FROM DOCUMENTO_ETIQUETA de',
'         WHERE de.CODIGO_DOC = d.CODIGO_DOC) AS ETIQUETAS',
'  FROM DOCUMENTO d',
'  JOIN EMPLEADO e ON d.DNI_AUTOR = e.DNI',
'  LEFT JOIN CATEGORIA c ON d.CODIGO_CAT = c.CODIGO_CAT',
'  LEFT JOIN TIPODOC t ON d.CODIGO_TIPO = t.CODIGO_TIPO',
' WHERE d.ESTADO_DOC = ''Publicado''',
'   AND (',
'       d.CODIGO_TIPO IS NULL',
'       OR EXISTS (',
'           SELECT 1',
'             FROM EMPLEADO emp',
'            WHERE UPPER(emp.CORREO) = UPPER(:APP_USER)',
'              AND (',
'                  UPPER(emp.ROL) = ''ADMINISTRADOR''',
'                  OR EXISTS (',
'                      SELECT 1',
'                        FROM TIPODOC_PERMISO tp',
'                       WHERE tp.CODIGO_TIPO = d.CODIGO_TIPO',
'                         AND UPPER(tp.ROL) = UPPER(emp.ROL)',
'                         AND tp.PUEDE_VISUALIZAR = ''S''',
'                  )',
'              )',
'       )',
'   )',
''))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>100000
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21207917734427298588)
,p_query_column_id=>3
,p_column_alias=>'AUTOR'
,p_column_display_sequence=>3
,p_column_heading=>'Autor'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21207918163180298589)
,p_query_column_id=>4
,p_column_alias=>'CATEGORIA'
,p_column_display_sequence=>4
,p_column_heading=>'Categoria'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21207916906503298587)
,p_query_column_id=>1
,p_column_alias=>'CODIGO_DOC'
,p_column_display_sequence=>1
,p_column_heading=>'Codigo Doc'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21207919353721298592)
,p_query_column_id=>7
,p_column_alias=>'ETIQUETAS'
,p_column_display_sequence=>7
,p_column_heading=>'Etiquetas'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21207918914254298591)
,p_query_column_id=>6
,p_column_alias=>'FECHA_SUBIDA'
,p_column_display_sequence=>6
,p_column_heading=>'Fecha Subida'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21207918571319298590)
,p_query_column_id=>5
,p_column_alias=>'TIPO_DOCUMENTO'
,p_column_display_sequence=>5
,p_column_heading=>'Tipo Documento'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(21207917382603298588)
,p_query_column_id=>2
,p_column_alias=>'TITULO'
,p_column_display_sequence=>2
,p_column_heading=>'Titulo'
,p_column_link=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.:22:P22_CODIGO_DOC:#CODIGO_DOC#'
,p_column_linktext=>'#TITULO#'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(21207915522753298270)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(21207915123379298269)
,p_button_name=>'RESET'
,p_static_id=>'reset'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>2086257187394300437
,p_button_image_alt=>'Reset'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:43:&APP_SESSION.::&DEBUG.:RR,43::'
,p_icon_css_classes=>'fa-undo'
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
