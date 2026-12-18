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
--     PAGE: 11
--   Manifest End
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

begin
null;
end;
/
prompt --application/pages/delete_00011
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>11);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Ficha de Empleado'
,p_alias=>'FICHA-DE-EMPLEADO'
,p_page_mode=>'MODAL'
,p_step_title=>'Ficha de Empleado'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(20580962420946177889)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(21031534742309476790)
,p_plug_name=>'Botones'
,p_static_id=>'botones'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(21031528561144476770)
,p_plug_name=>'Ficha de Empleado'
,p_static_id=>'ficha-de-empleado'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'EMPLEADO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_required_role=>wwv_flow_imp.id(20580962420946177889)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(21031535075902476826)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(21031534742309476790)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancelar'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(21031535745248476833)
,p_button_id=>wwv_flow_imp.id(21031535075902476826)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(21031537095985476837)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(21031534742309476790)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Crear'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_DNI'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(21031536268482476836)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(21031534742309476790)
,p_button_name=>'DESACTIVAR'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Desactivar'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>unistr('\00BFSeguro que deseas desactivar la cuenta de este empleado?')
,p_confirm_style=>'danger'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P11_DNI IS NOT NULL',
'AND :P11_ESTADO = ''Activo''',
'AND UPPER(TRIM(:P11_DNI)) != UPPER(TRIM(:F_USER_DNI))'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(21031536640813476837)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(21031534742309476790)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aplicar Cambios'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_DNI'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21031529662723476784)
,p_name=>'P11_APELLIDOS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_source_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_prompt=>'Apellidos'
,p_source=>'APELLIDOS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>60
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21031530825842476785)
,p_name=>'P11_CONTRASENA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_source_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_default=>'SELECT DBMS_RANDOM.STRING(''X'', 8) FROM DUAL'
,p_item_default_type=>'SQL_QUERY'
,p_prompt=>'Contrasena'
,p_source=>'CONTRASENA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21031530051087476784)
,p_name=>'P11_CORREO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_source_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_prompt=>'Correo'
,p_source=>'CORREO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>60
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21031528870951476774)
,p_name=>'P11_DNI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_source_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_prompt=>'DNI'
,p_source=>'DNI'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>9
,p_read_only_when=>'P11_DNI'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21031531344933476786)
,p_name=>'P11_ESTADO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_source_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_default=>'Activo'
,p_prompt=>'Estado'
,p_source=>'ESTADO'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Activo;Activo,Inactivo;Inactivo'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21031529228262476782)
,p_name=>'P11_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_source_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>40
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(21031530467670476785)
,p_name=>'P11_ROL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_item_source_plug_id=>wwv_flow_imp.id(21031528561144476770)
,p_prompt=>'Rol'
,p_source=>'ROL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC2:Administrador;Administrador,Creador;Creador,Revisor;Revisor,Lector;Lector'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(17869107867486432633)
,p_validation_name=>'CORREO_UNICO'
,p_static_id=>'correo-unico'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM empleado',
' WHERE UPPER(TRIM(correo)) = UPPER(TRIM(:P11_CORREO))',
'   AND (',
'       :REQUEST = ''CREATE''',
'       OR UPPER(TRIM(dni)) != UPPER(TRIM(:P11_DNI))',
'   )'))
,p_validation_type=>'NOT_EXISTS'
,p_error_message=>'Ya existe un empleado registrado con ese correo corporativo.'
,p_associated_item=>wwv_flow_imp.id(21031530051087476784)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(17869107719398432632)
,p_validation_name=>'DNI_UNICO'
,p_static_id=>'dni-unico'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM empleado',
' WHERE UPPER(TRIM(dni)) = UPPER(TRIM(:P11_DNI))'))
,p_validation_type=>'NOT_EXISTS'
,p_error_message=>'Ya existe un empleado registrado con ese DNI.'
,p_when_button_pressed=>wwv_flow_imp.id(21031537095985476837)
,p_associated_item=>wwv_flow_imp.id(21031528870951476774)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(21031538221717476842)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>unistr('Cerrar Recuadro de Di\00E1logo')
,p_static_id=>unistr('cerrar-recuadro-de-di\00E1logo')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>21031538221717476842
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(17869107962310432634)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'DESACTIVAR_EMPLEADO'
,p_static_id=>'desactivar-empleado'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE empleado',
'   SET estado = ''Inactivo''',
' WHERE dni = :P11_DNI;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(21031536268482476836)
,p_process_success_message=>'Cuenta de empleado desactivada correctamente.'
,p_internal_uid=>17869107962310432634
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(21031537405158476837)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(21031528561144476770)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Inicializar pantalla Ficha de Empleado'
,p_static_id=>'inicializar-pantalla-ficha-de-empleado'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>21031537405158476837
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(21031537829637476841)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(21031528561144476770)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Procesar pantalla Ficha de Empleado'
,p_static_id=>'procesar-pantalla-ficha-de-empleado'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>21031537829637476841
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
