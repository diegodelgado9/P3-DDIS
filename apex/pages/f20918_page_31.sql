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
--     PAGE: 31
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
null;
end;
/
prompt --application/pages/delete_00031
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>31);
end;
/
prompt --application/pages/page_00031
begin
wwv_flow_imp_page.create_page(
 p_id=>31
,p_name=>'Evaluar Documento'
,p_alias=>'EVALUAR-DOCUMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Evaluar Documento'
,p_reload_on_submit=>'A'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(20581016470546186742)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(22370869633895219222)
,p_plug_name=>'Evaluar documento'
,p_static_id=>'evaluar-documento'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(22370870135521219227)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(22370869633895219222)
,p_button_name=>'CANCELAR'
,p_static_id=>'cancelar'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancelar'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-times'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(22370870296369219228)
,p_button_id=>wwv_flow_imp.id(22370870135521219227)
,p_action_sequence=>10
,p_name=>'Cancelar'
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'cancelar'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25417061165808483413)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(22370869633895219222)
,p_button_name=>'DESCARGAR_REV'
,p_static_id=>'descargar-rev'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Descargar Archivo'
,p_button_execute_validations=>'N'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(22370870378025219229)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(22370869633895219222)
,p_button_name=>'EVALUAR'
,p_static_id=>'evaluar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Evaluar'
,p_button_position=>'CHANGE'
,p_icon_css_classes=>'fa-check'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(22370869703876219223)
,p_name=>'P31_CODIGO_DOC'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(22370869633895219222)
,p_prompt=>unistr('C\00F3digo')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_protection_level=>'B'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(22370869968933219225)
,p_name=>'P31_DECISION'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(22370869633895219222)
,p_prompt=>unistr('Decisi\00F3n')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:Aprobar;Aprobado,Rechazar;Rechazado'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(22370870028218219226)
,p_name=>'P31_MOTIVO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(22370869633895219222)
,p_prompt=>'Motivo (obligatorio si rechazas)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'Y',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(22370869824968219224)
,p_name=>'P31_TITULO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(22370869633895219222)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('T\00EDtulo')
,p_source=>'SELECT titulo FROM documento WHERE codigo_doc = :P31_CODIGO_DOC'
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(22370870479748219230)
,p_validation_name=>'Motivo obligatorio al rechazar'
,p_static_id=>'motivo-obligatorio-al-rechazar'
,p_validation_sequence=>10
,p_validation=>'P31_MOTIVO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Debes indicar un motivo de rechazo.'
,p_validation_condition=>'P31_DECISION'
,p_validation_condition2=>'Rechazado'
,p_validation_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(22370870602784219232)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>unistr('Cerrar di\00E1logo')
,p_static_id=>unistr('cerrar-di\00E1logo')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(22370870378025219229)
,p_process_when=>'DESCARGAR_REV'
,p_process_when_type=>'REQUEST_NOT_IN_CONDITION'
,p_internal_uid=>22370870602784219232
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25417061257736483414)
,p_process_sequence=>5
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Descargar Archivo Revisi\00F3n')
,p_static_id=>unistr('descargar-archivo-revisi\00F3n')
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
'     WHERE codigo_doc = :P31_CODIGO_DOC',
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
,p_process_when_button_id=>wwv_flow_imp.id(25417061165808483413)
,p_internal_uid=>25417061257736483414
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(22370870593614219231)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Evaluar documento'
,p_static_id=>'evaluar-documento'
,p_process_sql_clob=>'pr_evaluar_documento(:P31_CODIGO_DOC, :F_USER_DNI, :P31_DECISION, :P31_MOTIVO);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(22370870378025219229)
,p_process_success_message=>'Documento evaluado correctamente.'
,p_internal_uid=>22370870593614219231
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
