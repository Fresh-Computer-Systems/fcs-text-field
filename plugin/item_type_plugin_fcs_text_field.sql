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
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.15'
,p_default_workspace_id=>93579805771404309
,p_default_application_id=>102
,p_default_id_offset=>1102336097629473608
,p_default_owner=>'DEVEL'
);
end;
/
 
prompt APPLICATION 102 - Fresh Plugins
--
-- Application Export:
--   Application:     102
--   Name:            Fresh Plugins
--   Date and Time:   06:29 Tuesday May 5, 2026
--   Exported By:     CALEB.WHITE
--   Flashback:       0
--   Export Type:     Component Export
--   Manifest
--     PLUGIN: 2683279345372450462
--   Manifest End
--   Version:         24.2.15
--   Instance ID:     7765364639140160
--

begin
  -- replace components
  wwv_flow_imp.g_mode := 'REPLACE';
end;
/
prompt --application/shared_components/plugins/item_type/fcs_text_field
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(2683279345372450462)
,p_plugin_type=>'ITEM TYPE'
,p_name=>'FCS.TEXT_FIELD'
,p_display_name=>'FCS - Text Field'
,p_supported_component_types=>'APEX_APPLICATION_PAGE_ITEMS:APEX_APPL_PAGE_IG_COLUMNS'
,p_javascript_file_urls=>'#PLUGIN_FILES#fcs-text-field#MIN#.js'
,p_css_file_urls=>'#PLUGIN_FILES#fcs-text-field#MIN#.css'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'--',
'----------------------------------------------------------------------------------------------------------------------------------',
'--',
'procedure render (p_item   in            apex_plugin.t_item,',
'                  p_plugin in            apex_plugin.t_plugin,',
'                  p_param  in            apex_plugin.t_item_render_param,',
'                  p_result in out nocopy apex_plugin.t_item_render_result) as',
'  --',
'  l_escaped_value varchar2(32767)           := apex_escape.html(p_param.value);',
'  l_name          apex_plugin.t_input_name;',
'  l_display_value varchar2(32767);',
'  l_html          clob;',
'  --',
'  l_enter_submit  boolean                   := (coalesce(p_item.attributes.get_varchar2(''attribute_01''), ''N'') = ''Y'');',
'  l_is_disabled   boolean                   := (coalesce(p_item.attributes.get_varchar2(''attribute_02''), ''N'') = ''Y'');',
'  l_save_state    boolean                   := (coalesce(p_item.attributes.get_varchar2(''attribute_03''), ''N'') = ''Y''); -- Send On Page Submit',
'  l_keyboard      p_item.attribute_04%type  := p_item.attributes.get_varchar2(''attribute_04'');',
'  l_text_case     p_item.attribute_06%type  := p_item.attributes.get_varchar2(''attribute_06'');',
'  l_subtype       p_item.attribute_07%type  := p_item.attributes.get_varchar2(''attribute_07'');',
'  l_min_value     p_item.attribute_08%type  := p_item.attributes.get_varchar2(''attribute_08'');',
'  l_max_value     p_item.attribute_09%type  := p_item.attributes.get_varchar2(''attribute_09'');',
'  l_alignment     p_item.attribute_10%type  := p_item.attributes.get_varchar2(''attribute_10'');',
'  --',
'begin',
'  -- Debugging information',
'  if apex_application.g_debug then',
'      apex_plugin_util.debug_page_item(p_plugin, p_item, p_param.value, p_param.is_readonly, p_param.is_printer_friendly);',
'  end if;',
'  --',
'  if p_param.value_set_by_controller and',
'     p_param.is_readonly',
'  then',
'    return;',
'  end if;',
'  --',
'  if p_param.is_printer_friendly',
'  then',
'    --',
'    if not (l_is_disabled and not l_save_state)',
'    then',
'      apex_plugin_util.print_hidden_if_readonly (p_item  => p_item,',
'                                                 p_param => p_param);',
'    end if;',
'    --',
'    l_display_value := l_escaped_value;',
'    --',
'    apex_plugin_util.print_display_only (p_item_name        => p_item.name,',
'                                         p_display_value    => l_display_value,',
'                                         p_show_line_breaks => false,',
'                                         p_escape           => false,',
'                                         p_attributes       => p_item.element_attributes);',
'    --',
'  else',
'    --',
'    if (   not l_is_disabled',
'        or not p_param.is_readonly',
'        or (    l_is_disabled',
'            and l_save_state))',
'    then',
'      l_name := apex_plugin.get_input_name_for_item;',
'    end if;',
'    --',
'    l_html :=',
'        ''<input type="''||case when l_subtype != ''number'' then sys.htf.escape_sc(l_subtype) else ''text'' end||''" ''',
'     || apex_plugin_util.get_element_attributes (p_item,',
'                                                 l_name,',
'                                                   case when l_subtype = ''number'' then ''number_field apex-item-text apex-item-number'' else ''text_field apex-item-text'' end ||',
'                                                   case when l_text_case = ''U''    then '' u-textUpper'' when l_text_case = ''L'' then '' u-textLower'' else '''' end ||',
'                                                   case when l_alignment = ''end''  then '' u-textEnd'' end ||',
'                                                   case when p_param.is_readonly  then '' fcs-readonly-item'' end ||',
'                                                   case when l_text_case = ''U''    then '' u-textUpper'' when l_text_case = ''L'' then '' u-textLower'' else '''' end',
'                                                )',
'     || ''value="''||l_escaped_value||''" ''',
'     || ''size="''||p_item.element_width||''" ''',
'     || ''maxlength="''||p_item.element_max_length||''" ''',
'     --',
'     || case when l_subtype = ''number'' then ''inputmode="'' || l_keyboard || ''" '' end',
'     --',
'     || case when l_enter_submit and not l_is_disabled',
'        then',
'          ''onkeypress="return apex.submit({request:'''''' || p_item.name || '''''',submitIfEnter:event})" ''',
'        end',
'     --',
'     || case when l_is_disabled',
'        then',
'          case when l_save_state',
'          then',
'            ''readonly="readonly" ''',
'          else',
'            ''disabled="disabled" ''',
'          end',
'        when p_param.is_readonly',
'        then',
'          ''readonly="readonly" tabindex="-1" ''',
'        end',
'     || '' />'';',
'',
'    sys.htp.p(l_html);',
'    --',
'    if p_item.icon_css_classes is not null',
'    then',
'      sys.htp.prn(''<span class="apex-item-icon fa ''|| apex_escape.html_attribute(p_item.icon_css_classes) ||''" aria-hidden="true"></span>'');',
'    end if;',
'    --',
'    if l_is_disabled and l_save_state and not p_param.value_set_by_controller',
'    then',
'      wwv_flow_plugin_util.print_protected (p_item_name => p_item.name,',
'                                            p_value     => p_param.value);',
'    end if;',
'    --',
'    p_result.is_navigable := not l_is_disabled or not p_param.is_readonly;',
'    --',
'  end if;',
'  --',
'end render;',
'--',
'----------------------------------------------------------------------------------------------------------------------------------',
'--',
'procedure validate (p_item   in            apex_plugin.t_item,',
'                    p_plugin in            apex_plugin.t_plugin,',
'                    p_param  in            apex_plugin.t_item_validation_param,',
'                    p_result in out nocopy apex_plugin.t_item_validation_result) is',
'  --',
'  c_trim_spaces      constant varchar2(100) := nvl(p_item.attributes.get_varchar2(''attribute_05''), ''BOTH'');',
'  c_restricted_chars constant varchar2(4)   := chr(32) || chr(10) || chr(13) || chr(9);',
'  --',
'  l_value varchar2( 32767 );',
'  --',
'begin',
'  --',
'  if c_trim_spaces != ''NONE''',
'  then',
'    --',
'    l_value := case c_trim_spaces',
'                 when ''LEADING''  then ltrim(p_param.value, c_restricted_chars)',
'                 when ''TRAILING'' then rtrim(p_param.value, c_restricted_chars)',
'                 when ''BOTH''     then ltrim(rtrim(p_param.value, c_restricted_chars), c_restricted_chars)',
'               end;',
'    --',
'    if (   l_value != p_param.value',
'        or (    l_value       is     null',
'            and p_param.value is not null))',
'    then',
'      apex_util.set_session_state (p_name  => p_item.session_state_name,',
'                                   p_value => l_value);',
'    end if;',
'    --',
'  end if;',
'  --',
'end validate;',
'--',
'-------------------------------------------------------------------------------------------------------------------------------',
'--',
''))
,p_api_version=>3
,p_render_function=>'render'
,p_validation_function=>'validate'
,p_standard_attributes=>'VISIBLE:FORM_ELEMENT:SESSION_STATE:READONLY:QUICKPICK:SOURCE:ELEMENT:WIDTH:PLACEHOLDER:ICON:ENCRYPT:FILTER:LINK'
,p_substitute_attributes=>true
,p_version_scn=>46906723866563
,p_subscribe_plugin_settings=>true
,p_is_quick_pick=>true
,p_help_text=>'Displays a text field.'
,p_version_identifier=>'1.0'
,p_about_url=>'www.freshcomputers.com.au'
,p_plugin_comment=>'https://github.com/stefandobre/Template-Plugin-Text-Field'
,p_files_version=>403
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668526916495054035)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>40
,p_static_id=>'attribute_01'
,p_prompt=>'Submit when Enter pressed'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_is_translatable=>false
,p_help_text=>'Specify whether pressing the <em>Enter</em> key while in this field automatically submits the page.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668531833000043241)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>50
,p_static_id=>'attribute_02'
,p_prompt=>'Disabled'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_is_translatable=>false
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Specify whether this item is disabled, which prevents end users from changing the value.</p>',
'<p>A disabled text item still displays with the same HTML formatting, unlike an item type of <em>Display Only</em>, which removes the HTML formatting. Disabled text items are part of page source, which enables their session state to be evaluated. Con'
||'versely, display only items are not stored in session state.</p>'))
,p_attribute_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$$ DJP  - Is this equivalent to specifying Read Only = Always?',
'If so do we need this attribute?',
'',
'$$ CSW  - Disabled and readonly are 2 distinct behaviours in plain HTML, and even more different in APEX''s "Read Only" attribute.',
'For the purposes of this, APEX renders "Read Only = Always" fields as text elements but disabled will render the input element, but disable it.'))
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668536777762032864)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>60
,p_static_id=>'attribute_03'
,p_prompt=>'Send On Page Submit'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'N'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(1668531833000043241)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'Y'
,p_examples=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$$$ DJP - Why can this only be set when Disabled = Y?',
'',
'$$$ CSW - Disabled fields are generally excluded from form submission in HTML. The other form fields automatically send on submit, so this is an override to allow send even though it''s disabled.'))
,p_help_text=>'Specify whether the current item value is stored in session state when the page is submitted.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668541606106024319)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>100
,p_static_id=>'attribute_04'
,p_prompt=>'Virtual Keyboard'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'decimal'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'number'
,p_lov_type=>'STATIC'
,p_help_text=>'Select which virtual keyboard to display when using the number field on a touchscreen.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668546468180023090)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668541606106024319)
,p_display_sequence=>10
,p_display_value=>'Decimal'
,p_return_value=>'decimal'
,p_help_text=>'Numeric only keyboard, with an added decimal key.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668546885922022023)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668541606106024319)
,p_display_sequence=>20
,p_display_value=>'Numeric'
,p_return_value=>'numeric'
,p_help_text=>'Numeric only keyboard. This option is useful for monetary values, PIN, ZIP Codes, CC numbers, etc.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668547295418020669)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668541606106024319)
,p_display_sequence=>30
,p_display_value=>'Text'
,p_return_value=>'text'
,p_help_text=>'Regular alphanumeric keyboard.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668662266880010433)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>20
,p_static_id=>'attribute_05'
,p_prompt=>'Trim Spaces'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'BOTH'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'NOT_EQUALS'
,p_depending_on_expression=>'number'
,p_lov_type=>'STATIC'
,p_help_text=>'Select how the item value is trimmed after submitting the page. This setting trims spaces, tabs, and new lines from the text entered.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668667153250009572)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668662266880010433)
,p_display_sequence=>10
,p_display_value=>'Leading'
,p_return_value=>'LEADING'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668667559076008963)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668662266880010433)
,p_display_sequence=>20
,p_display_value=>'Trailing'
,p_return_value=>'TRAILING'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668667945406008231)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668662266880010433)
,p_display_sequence=>30
,p_display_value=>'Leading and Trailing'
,p_return_value=>'BOTH'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668668388451007451)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668662266880010433)
,p_display_sequence=>40
,p_display_value=>'None'
,p_return_value=>'NONE'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668673317729999234)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>30
,p_static_id=>'attribute_06'
,p_prompt=>'Text Case'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'N'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'NOT_EQUALS'
,p_depending_on_expression=>'number'
,p_lov_type=>'STATIC'
,p_help_text=>'Select how the item value text case is transformed.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668678262993998512)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668673317729999234)
,p_display_sequence=>10
,p_display_value=>'No Change'
,p_return_value=>'N'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668678637416997826)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668673317729999234)
,p_display_sequence=>20
,p_display_value=>'Lower'
,p_return_value=>'L'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668679067744997117)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668673317729999234)
,p_display_sequence=>30
,p_display_value=>'Upper'
,p_return_value=>'U'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668467228069076445)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>10
,p_static_id=>'attribute_07'
,p_prompt=>'Subtype'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>true
,p_default_value=>'text'
,p_is_translatable=>false
,p_lov_type=>'STATIC'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the HTML5 text subtype. This enables devices with on-screen keyboards to show an optimized keyboard layout specific to the subtype, for easier data input. The subtype selection is also used to render an appropriate link with the value of th'
||'e page item, if it is rendered read only. This attribute does not change the text item, or data entry, when using a physical keyboard.</p>',
'<p><strong><em>Note:</em></strong><em> This HTML5 feature only works in modern browsers. Older, non HTML5-compliant, browsers ignore this attribute and render the page item as a normal text field.</em></p>'))
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668472132953075380)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_display_sequence=>10
,p_display_value=>'Text'
,p_return_value=>'text'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668472560934074761)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_display_sequence=>20
,p_display_value=>'Number'
,p_return_value=>'number'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668472926482073785)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_display_sequence=>30
,p_display_value=>'E-Mail'
,p_return_value=>'email'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668473361539072669)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_display_sequence=>40
,p_display_value=>'Phone Number'
,p_return_value=>'tel'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668473777566071693)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_display_sequence=>50
,p_display_value=>'Search'
,p_return_value=>'search'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668474122295071112)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_display_sequence=>60
,p_display_value=>'URL'
,p_return_value=>'url'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668684719040982483)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>70
,p_static_id=>'attribute_08'
,p_prompt=>'Minimum Value'
,p_attribute_type=>'NUMBER'
,p_is_required=>false
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'number'
,p_examples=>wwv_flow_string.join(wwv_flow_t_varchar2(
'- 0',
'- 0.99'))
,p_help_text=>'Enter the minimum value permitted.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668689606684976702)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>9
,p_display_sequence=>80
,p_static_id=>'attribute_09'
,p_prompt=>'Maximum Value'
,p_attribute_type=>'NUMBER'
,p_is_required=>false
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'number'
,p_examples=>wwv_flow_string.join(wwv_flow_t_varchar2(
'- 1000',
'- 49.99'))
,p_help_text=>'Enter the maximum value permitted.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(1668694568064971229)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>10
,p_display_sequence=>90
,p_static_id=>'attribute_10'
,p_prompt=>'Number Alignment'
,p_attribute_type=>'SELECT LIST'
,p_is_required=>false
,p_default_value=>'start'
,p_is_translatable=>false
,p_depending_on_attribute_id=>wwv_flow_imp.id(1668467228069076445)
,p_depending_on_has_to_exist=>true
,p_depending_on_condition_type=>'EQUALS'
,p_depending_on_expression=>'number'
,p_lov_type=>'STATIC'
,p_help_text=>'Select how to align the number that displays.'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668699452807970640)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668694568064971229)
,p_display_sequence=>10
,p_display_value=>'Start'
,p_return_value=>'start'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668699882515970078)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668694568064971229)
,p_display_sequence=>20
,p_display_value=>'Center'
,p_return_value=>'center'
);
wwv_flow_imp_shared.create_plugin_attr_value(
 p_id=>wwv_flow_imp.id(1668700248149969201)
,p_plugin_attribute_id=>wwv_flow_imp.id(1668694568064971229)
,p_display_sequence=>30
,p_display_value=>'End'
,p_return_value=>'end'
);
end;
/
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '2166756E6374696F6E28652C742C69297B2275736520737472696374223B76617220733D7B6973526561644F6E6C793A21312C697344697361626C65643A21312C6973456E7465725375626D69743A21312C69735361766553746174653A21312C746578';
wwv_flow_imp.g_varchar2_table(2) := '74436173653A224E222C737562547970653A2274657874227D3B77696E646F772E666373546578744669656C643D28652C61293D3E7B613D692E657874656E642821302C7B7D2C732C61293B636F6E737420643D742865293B612E697344697361626C65';
wwv_flow_imp.g_varchar2_table(3) := '64262673657454696D656F7574282828293D3E7B6C657420652C743D69282223222B643F2E6964292E636C6F7365737428222E612D494722293B76617220733B742E6C656E6774683E30262628653D742E696E7465726163746976654772696428226765';
wwv_flow_imp.g_varchar2_table(4) := '74566965777322293F2E67726964292C65262628733D652E676574436F6C756D6E7328293F2E66696E642828653D3E643F2E69643F2E696E636C7564657328652E656C656D656E744964292929292C732626652E6D6F64656C3F2E666F72456163682828';
wwv_flow_imp.g_varchar2_table(5) := '28652C742C69293D3E7B7D29297D292C353030297D7D28617065782E7574696C2C617065782E6974656D2C617065782E6A5175657279293B';
end;
/
begin
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(1353897360155064754)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_file_name=>'fcs-text-field.min.js'
,p_mime_type=>'text/javascript'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '2E6663732D64697361626C65642D6974656D7B706F696E7465722D6576656E74733A616C6C3B636F6C6F723A233730373037307D74643E6469763E2E6663732D64697361626C65642D6974656D7B636F6C6F723A233730373037307D2E617065782D6974';
wwv_flow_imp.g_varchar2_table(2) := '656D2D746578742E6663732D726561646F6E6C792D6974656D7B636F6C6F723A233030303B6261636B67726F756E642D636F6C6F723A236530646564653B6F7061636974793A313B706F696E7465722D6576656E74733A616C6C7D2E617065782D697465';
wwv_flow_imp.g_varchar2_table(3) := '6D2D746578742E6663732D726561646F6E6C792D6974656D3A686F7665727B6261636B67726F756E642D636F6C6F723A236530646564657D2E617065782D6974656D2D746578742E6663732D726561646F6E6C792D6974656D3A666F6375737B6261636B';
wwv_flow_imp.g_varchar2_table(4) := '67726F756E642D636F6C6F723A2365306465646521696D706F7274616E747D';
end;
/
begin
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(1353905582088127481)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_file_name=>'fcs-text-field.min.css'
,p_mime_type=>'text/css'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '2F2A0D0A202A204643532054657874204669656C642041504558204974656D20706C7567696E0D0A202A2F0D0A0D0A2F2A676C6F62616C2077696E646F772C617065782A2F0D0A2866756E6374696F6E28207574696C2C20614974656D2C20242029207B';
wwv_flow_imp.g_varchar2_table(2) := '0D0A20202275736520737472696374223B0D0A0D0A20207661722064656661756C744F7074696F6E73203D207B0D0A202020206973526561644F6E6C793A2066616C73652C0D0A20202020697344697361626C65643A2066616C73652C0D0A2020202069';
wwv_flow_imp.g_varchar2_table(3) := '73456E7465725375626D69743A2066616C73652C0D0A2020202069735361766553746174653A2066616C73652C0D0A2020202074657874436173653A20224E222C0D0A20202020737562547970653A202274657874222C0D0A207D3B0D0A0D0A20202F2A';
wwv_flow_imp.g_varchar2_table(4) := '2A0D0A2020202A0D0A2020202A2040706172616D206974656D49640D0A2020202A2040706172616D206F7074696F6E73206F7074696F6E733A207B0D0A2020202A2020206973526561644F6E6C793A20626F6F6C65616E3B0D0A2020202A202020697344';
wwv_flow_imp.g_varchar2_table(5) := '697361626C65643A20626F6F6C65616E3B0D0A2020202A2020206973456E7465725375626D69743A20626F6F6C65616E3B0D0A2020202A20202069735361766553746174653A20626F6F6C65616E3B0D0A2020202A20202074657874436173653A20224E';
wwv_flow_imp.g_varchar2_table(6) := '22207C20225522207C20224C223B0D0A2020202A202020737562547970653A20227465787422207C2022656D61696C22207C202270686F6E6522207C202273656172636822207C202275726C223B0D0A2020202A207D0D0A2020202A2F0D0A202077696E';
wwv_flow_imp.g_varchar2_table(7) := '646F772E666373546578744669656C64203D20286974656D49642C206F7074696F6E7329203D3E207B0D0A202020202F2F20636F7079206F7074696F6E7320616E64206170706C792064656661756C74730D0A202020206F7074696F6E73203D20242E65';
wwv_flow_imp.g_varchar2_table(8) := '7874656E642820747275652C207B7D2C2064656661756C744F7074696F6E732C206F7074696F6E7320293B0D0A20202020636F6E7374206974656D203D20614974656D286974656D4964293B0D0A202020202F2F20696620286F7074696F6E732E746578';
wwv_flow_imp.g_varchar2_table(9) := '7443617365203D3D3D20274E2729207B0D0A202020202F2F20202072657475726E3B0D0A202020202F2F207D0D0A2020202069662028216F7074696F6E732E697344697361626C656429207B0D0A20202020202072657475726E3B0D0A202020207D0D0A';
wwv_flow_imp.g_varchar2_table(10) := '0D0A202020202F2F20536F6D6574696D65732074686520746578746669656C6420697320696E69746961746564206265666F7265207468652049472C20736F2064656C617920746865207365617263682E0D0A2020202073657454696D656F7574282829';
wwv_flow_imp.g_varchar2_table(11) := '203D3E207B0D0A2020202020206C6574205F677269643B0D0A2020202020202F2F204C6F6F6B20666F7220494720616E642067657420677269642E0D0A2020202020206C6574205F696724203D202428272327202B206974656D3F2E6964292E636C6F73';
wwv_flow_imp.g_varchar2_table(12) := '65737428272E612D494727293B0D0A202020202020696620285F6967242E6C656E677468203E203029207B0D0A20202020202020205F67726964203D205F6967242E696E746572616374697665477269642827676574566965777327293F2E677269643B';
wwv_flow_imp.g_varchar2_table(13) := '0D0A2020202020207D0D0A0D0A20202020202076617220636F6C756D6E3B0D0A202020202020696620285F6772696429207B0D0A20202020202020202F2F2046696E642074686520636F6C756D6E2072656C6174656420746F2074686520746578742066';
wwv_flow_imp.g_varchar2_table(14) := '69656C642E0D0A2020202020202020636F6C756D6E203D205F677269642E676574436F6C756D6E7328293F2E66696E6428636F6C203D3E206974656D3F2E69643F2E696E636C7564657328636F6C2E656C656D656E74496429293B0D0A2020202020207D';
wwv_flow_imp.g_varchar2_table(15) := '0D0A20202020202069662028636F6C756D6E29207B0D0A20202020202020202F2F205570646174652065616368207265636F726420696E2074686520636F6C756D6E2E0D0A20202020202020205F677269642E6D6F64656C3F2E666F7245616368282872';
wwv_flow_imp.g_varchar2_table(16) := '65636F72642C20696E6465782C20696429203D3E207B0D0A202020202020202020202F2F20636F6E73742076616C203D205F677269642E6D6F64656C2E67657456616C7565287265636F72642C20636F6C756D6E2E70726F7065727479293B0D0A202020';
wwv_flow_imp.g_varchar2_table(17) := '202020202020202F2F20696620286F7074696F6E732E7465787443617365203D3D3D2027552729207B0D0A202020202020202020202F2F2020205F677269642E6D6F64656C2E73657456616C7565287265636F72642C20636F6C756D6E2E70726F706572';
wwv_flow_imp.g_varchar2_table(18) := '74792C2076616C3F2E746F5570706572436173652829293B0D0A202020202020202020202F2F207D20656C736520696620286F7074696F6E732E7465787443617365203D3D3D20274C2729207B0D0A202020202020202020202F2F2020205F677269642E';
wwv_flow_imp.g_varchar2_table(19) := '6D6F64656C2E73657456616C7565287265636F72642C20636F6C756D6E2E70726F70657274792C2076616C3F2E746F4C6F776572436173652829293B0D0A202020202020202020202F2F207D0D0A20202020202020207D293B0D0A2020202020207D0D0A';
wwv_flow_imp.g_varchar2_table(20) := '202020207D2C20353030293B0D0A20207D3B0D0A7D292820617065782E7574696C2C20617065782E6974656D2C20617065782E6A517565727920293B0D0A';
end;
/
begin
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(1412336178997677901)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_file_name=>'fcs-text-field.js'
,p_mime_type=>'text/javascript'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '2E6663732D64697361626C65642D6974656D207B200D0A2020202020706F696E7465722D6576656E74733A20616C6C3B0D0A2020202020636F6C6F723A20233730373037303B0D0A7D0D0A7464203E20646976203E202E6663732D64697361626C65642D';
wwv_flow_imp.g_varchar2_table(2) := '6974656D207B0D0A2020202020636F6C6F723A20233730373037303B0D0A7D0D0A0D0A2F2A205573696E6720636C61737320617065782D6974656D2D746578742061732077656C6C206173206663732D726561646F6E6C792D6974656D20676976657320';
wwv_flow_imp.g_varchar2_table(3) := '6974207072696F72697479206F76657220746865207468656D65202A2F0D0A2E617065782D6974656D2D746578742E6663732D726561646F6E6C792D6974656D207B200D0A2020202020636F6C6F723A20626C61636B3B0D0A20202020206261636B6772';
wwv_flow_imp.g_varchar2_table(4) := '6F756E642D636F6C6F723A20726762283232342C203232322C20323232293B0D0A20202020206F7061636974793A20313B0D0A2020202020706F696E7465722D6576656E74733A20616C6C3B0D0A7D0D0A0D0A2E617065782D6974656D2D746578742E66';
wwv_flow_imp.g_varchar2_table(5) := '63732D726561646F6E6C792D6974656D3A686F766572207B200D0A20202020206261636B67726F756E642D636F6C6F723A20726762283232342C203232322C20323232293B0D0A7D0D0A0D0A2E617065782D6974656D2D746578742E6663732D72656164';
wwv_flow_imp.g_varchar2_table(6) := '6F6E6C792D6974656D3A666F637573207B200D0A20202020206261636B67726F756E642D636F6C6F723A20726762283232342C203232322C20323232292021696D706F7274616E743B0D0A7D0D0A';
end;
/
begin
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(1412336863647680245)
,p_plugin_id=>wwv_flow_imp.id(2683279345372450462)
,p_file_name=>'fcs-text-field.css'
,p_mime_type=>'text/css'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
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
