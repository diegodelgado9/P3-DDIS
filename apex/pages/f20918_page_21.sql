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
--     PAGE: 21
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
null;
end;
/
prompt --application/pages/delete_00021
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>21);
end;
/
prompt --application/pages/page_00021
begin
wwv_flow_imp_page.create_page(
 p_id=>21
,p_name=>'Subir Nuevo Documento'
,p_alias=>'SUBIR-NUEVO-DOCUMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Subir Nuevo Documento'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(20581149472150489759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18751338848830849540)
,p_plug_name=>'Datos del Documento'
,p_static_id=>'datos-del-documento'
,p_title=>'Datos del Documento'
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
 p_id=>wwv_flow_imp.id(18751339700550849549)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_button_name=>'CREAR'
,p_static_id=>'crear'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Subir Documento'
,p_button_position=>'CREATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18751339548061849547)
,p_name=>'P21_ARCHIVO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_prompt=>'Adjuntar Archivo (PDF, DOCX, etc.)'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_multiple_files', 'N',
  'display_as', 'INLINE',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18751339600265849548)
,p_name=>'P21_ARCHIVO_URL'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_prompt=>'O enlace externo (URL)'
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18751339148323849543)
,p_name=>'P21_CODIGO_CAT'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_prompt=>unistr('Categor\00EDa')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'SELECT nombre_cat AS d, codigo_cat AS r FROM categoria ORDER BY nombre_cat'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18751338908406849541)
,p_name=>'P21_CODIGO_DOC'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_prompt=>unistr('C\00F3digo de Documento')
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18751339219814849544)
,p_name=>'P21_CODIGO_TIPO'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_prompt=>'Tipo de Documento'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT t.nombre_tipo AS d, t.codigo_tipo AS r',
'  FROM tipodoc t',
'  JOIN tipodoc_permiso tp ON tp.codigo_tipo = t.codigo_tipo',
' WHERE tp.rol = :F_USER_ROL',
'   AND tp.puede_escribir = ''S''',
' ORDER BY t.nombre_tipo',
''))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18751339331637849545)
,p_name=>'P21_ETIQUETAS'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_prompt=>'Etiquetas'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>'SELECT nombre_etiqueta AS d, nombre_etiqueta AS r FROM etiqueta ORDER BY nombre_etiqueta'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18751339405042849546)
,p_name=>'P21_RESUMEN_CAMBIOS'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_item_default=>unistr('Versi\00F3n inicial')
,p_prompt=>unistr('Resumen de la versi\00F3n inicial')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18751339026542849542)
,p_name=>'P21_TITULO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(18751338848830849540)
,p_prompt=>unistr('T\00EDtulo')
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
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(21154050100565355901)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Cerrar Modal'
,p_static_id=>'cerrar-modal'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(18751339700550849549)
,p_internal_uid=>21154050100565355901
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(18751339817699849550)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Crear Documento y Versi\00F3n 1.0')
,p_static_id=>unistr('crear-documento-y-versi\00F3n-1-0')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_blob     BLOB;',
'    v_filename VARCHAR2(255);',
'    v_mime     VARCHAR2(255);',
'BEGIN',
'    IF :P21_ARCHIVO IS NOT NULL THEN',
'        SELECT blob_content, filename, mime_type',
'          INTO v_blob, v_filename, v_mime',
'          FROM apex_application_temp_files',
'         WHERE name = :P21_ARCHIVO;',
'    END IF;',
'',
'    pkg_repositorio.crear_documento(',
'        p_codigo_doc      => :P21_CODIGO_DOC,',
'        p_titulo          => :P21_TITULO,',
'        p_dni_autor       => :F_USER_DNI,',
'        p_codigo_cat      => :P21_CODIGO_CAT,',
'        p_codigo_tipo     => :P21_CODIGO_TIPO,',
'        p_etiquetas       => :P21_ETIQUETAS,',
'        p_resumen_cambios => :P21_RESUMEN_CAMBIOS,',
'        p_archivo_url     => :P21_ARCHIVO_URL,',
'        p_archivo_blob    => v_blob,',
'        p_nombre_archivo  => v_filename,',
'        p_mime_type       => v_mime',
'    );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(18751339700550849549)
,p_process_success_message=>'Documento creado correctamente en estado Borrador (v1.0).'
,p_internal_uid=>18751339817699849550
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
