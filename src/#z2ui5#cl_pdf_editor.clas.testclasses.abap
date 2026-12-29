CLASS ltcl_editor DEFINITION FINAL
  FOR TESTING RISK LEVEL HARMLESS DURATION MEDIUM.

  PRIVATE SECTION.

    " the editor driven through the real framework, one roundtrip per call
    DATA mo_test TYPE REF TO /z2ui5/cl_ui5_test.

    METHODS setup RAISING cx_static_check.

    METHODS starts_with_the_sample    FOR TESTING RAISING cx_static_check.
    METHODS preview_is_a_pdf          FOR TESTING RAISING cx_static_check.
    METHODS select_shows_properties   FOR TESTING RAISING cx_static_check.
    METHODS edit_changes_the_element  FOR TESTING RAISING cx_static_check.
    METHODS edit_survives_a_selection FOR TESTING RAISING cx_static_check.
    METHODS add_behind_the_selection  FOR TESTING RAISING cx_static_check.
    METHODS add_every_type            FOR TESTING RAISING cx_static_check.
    METHODS delete_selected           FOR TESTING RAISING cx_static_check.
    METHODS move_up_and_down          FOR TESTING RAISING cx_static_check.
    METHODS columns_of_a_table        FOR TESTING RAISING cx_static_check.
    METHODS form_properties           FOR TESTING RAISING cx_static_check.
    METHODS new_form_is_empty         FOR TESTING RAISING cx_static_check.
    METHODS wrong_colour_keeps_pdf    FOR TESTING RAISING cx_static_check.
    METHODS download_hands_over_pdf   FOR TESTING RAISING cx_static_check.
    METHODS code_is_the_method_get    FOR TESTING RAISING cx_static_check.
    METHODS code_reads_as_the_form    FOR TESTING RAISING cx_static_check.
    METHODS code_in_statements        FOR TESTING RAISING cx_static_check.
    METHODS code_is_copied            FOR TESTING RAISING cx_static_check.
    METHODS class_in_class_out        FOR TESTING RAISING cx_static_check.
    METHODS class_without_a_form      FOR TESTING RAISING cx_static_check.
    METHODS class_for_a_form_alone    FOR TESTING RAISING cx_static_check.
    METHODS every_sample_opens        FOR TESTING RAISING cx_static_check.
    METHODS export_warns_of_interface FOR TESTING RAISING cx_static_check.
    METHODS import_keeps_other_methods FOR TESTING RAISING cx_static_check.

    "! The source of a class the system does not have
    METHODS a_class
      RETURNING
        VALUE(result) TYPE string.
    METHODS paste_opens_a_form        FOR TESTING RAISING cx_static_check.
    METHODS paste_that_is_no_form     FOR TESTING RAISING cx_static_check.
    "! The layout of an Adobe form, as the form builder writes an XDP file
    "! @parameter page | the medium and the content area; A4 without it
    METHODS an_adobe_form
      IMPORTING
        page          TYPE string OPTIONAL
      RETURNING
        VALUE(result) TYPE string.
    METHODS adobe_form_is_a_form      FOR TESTING RAISING cx_static_check.
    METHODS adobe_form_as_a_file      FOR TESTING RAISING cx_static_check.
    METHODS adobe_form_of_its_own_size FOR TESTING RAISING cx_static_check.
    METHODS adobe_form_that_is_broken FOR TESTING RAISING cx_static_check.
    METHODS dash_leading_and_pages    FOR TESTING RAISING cx_static_check.
    METHODS adobe_form_names_its_class FOR TESTING RAISING cx_static_check.
    METHODS adobe_form_asks_first     FOR TESTING RAISING cx_static_check.
    METHODS adobe_form_notes_in_draft FOR TESTING RAISING cx_static_check.
    METHODS adobe_form_with_its_types FOR TESTING RAISING cx_static_check.
    METHODS adobe_form_types_unknown  FOR TESTING RAISING cx_static_check.
    "! The interface of an Adobe form, as abapGit writes it (.sfpi.xml)
    "! @parameter name | the parameter
    "! @parameter type | its type
    METHODS an_interface
      IMPORTING
        name          TYPE string
        type          TYPE string
      RETURNING
        VALUE(result) TYPE string.
    METHODS data_class_offers_fields  FOR TESTING RAISING cx_static_check.
    METHODS data_class_fills_preview  FOR TESTING RAISING cx_static_check.
    METHODS data_class_that_is_none   FOR TESTING RAISING cx_static_check.
    METHODS field_into_a_text         FOR TESTING RAISING cx_static_check.
    METHODS field_table_and_column    FOR TESTING RAISING cx_static_check.
    METHODS absolute_shows_the_canvas FOR TESTING RAISING cx_static_check.
    METHODS canvas_rows_of_the_form   FOR TESTING RAISING cx_static_check.
    METHODS canvas_moves_an_element   FOR TESTING RAISING cx_static_check.
    METHODS canvas_removes_and_adds   FOR TESTING RAISING cx_static_check.
    METHODS canvas_columns            FOR TESTING RAISING cx_static_check.
    METHODS canvas_and_properties     FOR TESTING RAISING cx_static_check.
    METHODS canvas_before_any_event   FOR TESTING RAISING cx_static_check.
    METHODS printout_instead_of_canvas FOR TESTING RAISING cx_static_check.
    METHODS view_stays_with_the_sample FOR TESTING RAISING cx_static_check.
    METHODS layout_is_a_form_property FOR TESTING RAISING cx_static_check.
    METHODS add_on_the_canvas         FOR TESTING RAISING cx_static_check.
    METHODS barcode_and_image         FOR TESTING RAISING cx_static_check.
    METHODS image_upload              FOR TESTING RAISING cx_static_check.
    METHODS image_upload_refused      FOR TESTING RAISING cx_static_check.
    METHODS image_upload_svg          FOR TESTING RAISING cx_static_check.
    METHODS check_of_turned_and_image FOR TESTING RAISING cx_static_check.
    METHODS unknown_placeholder       FOR TESTING RAISING cx_static_check.
    METHODS flow_to_canvas_places     FOR TESTING RAISING cx_static_check.
    METHODS definition_is_checked     FOR TESTING RAISING cx_static_check.
    METHODS export_for_702            FOR TESTING RAISING cx_static_check.
    METHODS draft_is_stored           FOR TESTING RAISING cx_static_check.
    METHODS draft_comes_back          FOR TESTING RAISING cx_static_check.
    METHODS text_conditions_and_more  FOR TESTING RAISING cx_static_check.
    METHODS barcode_symbology         FOR TESTING RAISING cx_static_check.
    METHODS table_sums_and_lines      FOR TESTING RAISING cx_static_check.
    METHODS block_per_row             FOR TESTING RAISING cx_static_check.
    METHODS header_footer_areas       FOR TESTING RAISING cx_static_check.
    METHODS field_with_a_format       FOR TESTING RAISING cx_static_check.
    METHODS background_and_font       FOR TESTING RAISING cx_static_check.
    METHODS archive_and_e_invoice     FOR TESTING RAISING cx_static_check.
    METHODS canvas_symbology_and_block FOR TESTING RAISING cx_static_check.
    METHODS html_element              FOR TESTING RAISING cx_static_check.
    METHODS html_takes_a_field        FOR TESTING RAISING cx_static_check.
    METHODS html_on_the_canvas        FOR TESTING RAISING cx_static_check.
    METHODS right_to_left             FOR TESTING RAISING cx_static_check.
    METHODS column_barcode            FOR TESTING RAISING cx_static_check.
    METHODS delete_of_a_row           FOR TESTING RAISING cx_static_check.
    METHODS duplicate_an_element      FOR TESTING RAISING cx_static_check.
    METHODS drag_a_row                FOR TESTING RAISING cx_static_check.
    METHODS undo_and_redo             FOR TESTING RAISING cx_static_check.
    METHODS undo_of_what_was_typed    FOR TESTING RAISING cx_static_check.
    METHODS undo_starts_with_a_form   FOR TESTING RAISING cx_static_check.
    METHODS pane_of_element_or_form   FOR TESTING RAISING cx_static_check.
    METHODS colour_is_picked          FOR TESTING RAISING cx_static_check.
    METHODS keys_are_bound            FOR TESTING RAISING cx_static_check.
    METHODS nothing_selected          FOR TESTING RAISING cx_static_check.
    METHODS samples_with_a_printout   FOR TESTING RAISING cx_static_check.
    METHODS field_out_of_the_menu     FOR TESTING RAISING cx_static_check.
    METHODS bold_and_italic           FOR TESTING RAISING cx_static_check.
    METHODS block_moves_its_rows_in   FOR TESTING RAISING cx_static_check.
    METHODS several_rows_at_once      FOR TESTING RAISING cx_static_check.
    METHODS copy_into_another_form    FOR TESTING RAISING cx_static_check.
    METHODS placeholder_is_declared   FOR TESTING RAISING cx_static_check.
    METHODS canvas_click_selects      FOR TESTING RAISING cx_static_check.
    METHODS hidden_for_a_while        FOR TESTING RAISING cx_static_check.
    METHODS hidden_on_the_canvas      FOR TESTING RAISING cx_static_check.
    METHODS printed_when_it_changed   FOR TESTING RAISING cx_static_check.
    METHODS sample_values_of_the_user FOR TESTING RAISING cx_static_check.
    METHODS field_as_an_amount        FOR TESTING RAISING cx_static_check.
    METHODS choices_of_a_condition    FOR TESTING RAISING cx_static_check.
    METHODS dropped_onto_a_block      FOR TESTING RAISING cx_static_check.
    METHODS columns_in_the_pane       FOR TESTING RAISING cx_static_check.
    METHODS check_lists_what_is_wrong FOR TESTING RAISING cx_static_check.
    METHODS class_as_a_file           FOR TESTING RAISING cx_static_check.
    METHODS rows_of_a_sample_table    FOR TESTING RAISING cx_static_check.
    METHODS changed_form_is_asked_for FOR TESTING RAISING cx_static_check.
    METHODS look_for_the_ticked       FOR TESTING RAISING cx_static_check.
    METHODS outside_the_page          FOR TESTING RAISING cx_static_check.
    METHODS help_and_used_colours     FOR TESTING RAISING cx_static_check.
    METHODS data_of_a_real_document   FOR TESTING RAISING cx_static_check.
    METHODS json_behind_a_line_end    FOR TESTING RAISING cx_static_check.
    METHODS name_too_long_to_declare  FOR TESTING RAISING cx_static_check.
    METHODS unknown_names_all_listed  FOR TESTING RAISING cx_static_check.
    METHODS canvas_keeps_column_title FOR TESTING RAISING cx_static_check.
    METHODS delete_key_in_the_list    FOR TESTING RAISING cx_static_check.
    METHODS broken_form_is_no_download FOR TESTING RAISING cx_static_check.
    METHODS dates_of_a_json_document  FOR TESTING RAISING cx_static_check.
    METHODS blocks_have_their_own_names FOR TESTING RAISING cx_static_check.
    METHODS block_copied_with_its_rows FOR TESTING RAISING cx_static_check.
    METHODS renamed_block_keeps_its_rows FOR TESTING RAISING cx_static_check.
    METHODS import_and_export_are_one FOR TESTING RAISING cx_static_check.
    METHODS renamed_class_is_exported FOR TESTING RAISING cx_static_check.
    METHODS typed_and_closed_is_drafted FOR TESTING RAISING cx_static_check.
    METHODS other_message_of_the_class FOR TESTING RAISING cx_static_check.
    METHODS values_in_any_case        FOR TESTING RAISING cx_static_check.
    METHODS layout_of_a_broken_form   FOR TESTING RAISING cx_static_check.
    METHODS whole_class_in_the_editor FOR TESTING RAISING cx_static_check.
    METHODS numbers_have_decimals     FOR TESTING RAISING cx_static_check.
    METHODS formats_of_both_selects   FOR TESTING RAISING cx_static_check.
    METHODS canvas_measures_a_table   FOR TESTING RAISING cx_static_check.
    METHODS keys_after_a_dialog       FOR TESTING RAISING cx_static_check.
    METHODS new_table_of_the_class    FOR TESTING RAISING cx_static_check.
    METHODS canvas_to_flow_keeps_blocks FOR TESTING RAISING cx_static_check.

    "! The position of a field in the list of the data fields, 0 for none
    METHODS field_index
      IMPORTING
        path          TYPE string
        kind          TYPE string
      RETURNING
        VALUE(result) TYPE i.

    "! The form the editor holds after the last roundtrip
    METHODS form
      RETURNING
        VALUE(result) TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.

    "! An element of that form
    METHODS element
      IMPORTING
        index         TYPE i
      RETURNING
        VALUE(result) TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.

    "! The position of the first element of a type, 0 for none
    METHODS first_of
      IMPORTING
        type          TYPE string
      RETURNING
        VALUE(result) TYPE i.

ENDCLASS.

CLASS ltcl_editor IMPLEMENTATION.

  METHOD setup.
    " the editor opens on the class; the tests work on the elements of the
    " form, so that is the tab they start on
    DATA temp1 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp1 TYPE /z2ui5/cl_pdf_editor.
    mo_test = /z2ui5/cl_ui5_test=>start( temp1 ).
    mo_test->set_model( path = `/MV_TAB`
                        val  = `ELEMENTS` ).
    mo_test->event( `TAB` ).
  ENDMETHOD.

  METHOD form.
    " the instance of the last roundtrip - an older reference is a dead one
    DATA temp2 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp2 ?= mo_test->app( ).
    result = temp2->form( ).
  ENDMETHOD.

  METHOD element.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    ls_form = form( ).
    FIELD-SYMBOLS <temp3> LIKE LINE OF ls_form-t_element.
    DATA temp4 LIKE sy-tabix.
    temp4 = sy-tabix.
    READ TABLE ls_form-t_element INDEX index ASSIGNING <temp3>.
    sy-tabix = temp4.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    result = <temp3>.
  ENDMETHOD.

  METHOD first_of.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    ls_form = form( ).
    LOOP AT ls_form-t_element ASSIGNING <element>.
      IF <element>-type = type.
        result = sy-tabix.
        RETURN.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD delete_of_a_row.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " the bin of the first row, while the third element is selected: that
    " row goes, and the selection stays with its element
    ls_before = form( ).
    DATA temp5 TYPE string_table.
    CLEAR temp5.
    INSERT `2` INTO TABLE temp5.
    mo_test->event( val   = `SELECT`
                    t_arg = temp5 ).
    DATA temp7 TYPE string_table.
    CLEAR temp7.
    INSERT `0` INTO TABLE temp7.
    mo_test->event( val   = `DELETE`
                    t_arg = temp7 ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp9> LIKE LINE OF ls_before-t_element.
    DATA temp10 LIKE sy-tabix.
    temp10 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 2 ASSIGNING <temp9>.
    sy-tabix = temp10.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp1> LIKE LINE OF ls_form-t_element.
    DATA temp2 LIKE sy-tabix.
    temp2 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp1>.
    sy-tabix = temp2.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp9> act = <temp1> ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/1/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    " every row has its bin and its copy
    DATA temp1 TYPE xsdboolean.
    temp1 = boolc( mo_test->view_xml( ) CS `sap-icon://delete` ).
    cl_abap_unit_assert=>assert_true( temp1 ).
    DATA temp3 TYPE xsdboolean.
    temp3 = boolc( mo_test->view_xml( ) CS `<CustomListItem` ).
    cl_abap_unit_assert=>assert_true( temp3 ).
    " a row that is not there
    DATA temp11 TYPE string_table.
    CLEAR temp11.
    INSERT `99` INTO TABLE temp11.
    mo_test->event( val   = `DELETE`
                    t_arg = temp11 ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element ) act = lines( form( )-t_element ) ).
  ENDMETHOD.

  METHOD duplicate_an_element.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_copy LIKE LINE OF ls_form-t_element.
    ls_before = form( ).
    DATA temp13 TYPE string_table.
    CLEAR temp13.
    INSERT `1` INTO TABLE temp13.
    mo_test->event( val   = `DUPLICATE`
                    t_arg = temp13 ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 1 act = lines( ls_form-t_element ) ).
    " behind what it was made of, with its name - and selected
    FIELD-SYMBOLS <temp15> LIKE LINE OF ls_before-t_element.
    DATA temp16 LIKE sy-tabix.
    temp16 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 2 ASSIGNING <temp15>.
    sy-tabix = temp16.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_copy = <temp15>.
    ls_copy-name = |{ ls_copy-name } copy|.
    FIELD-SYMBOLS <temp17> LIKE LINE OF ls_form-t_element.
    DATA temp18 LIKE sy-tabix.
    temp18 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp17>.
    sy-tabix = temp18.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = ls_copy act = <temp17> ).
    FIELD-SYMBOLS <temp19> LIKE LINE OF ls_before-t_element.
    DATA temp20 LIKE sy-tabix.
    temp20 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 3 ASSIGNING <temp19>.
    sy-tabix = temp20.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp3> LIKE LINE OF ls_form-t_element.
    DATA temp4 LIKE sy-tabix.
    temp4 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp3>.
    sy-tabix = temp4.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp19> act = <temp3> ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).

    " the key copies the selected element; on a canvas a copy stands apart
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    ls_before = form( ).
    mo_test->event( `DUPLICATE_KEY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp21> LIKE LINE OF ls_before-t_element.
    DATA temp22 LIKE sy-tabix.
    temp22 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp21>.
    sy-tabix = temp22.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp5> LIKE LINE OF ls_form-t_element.
    DATA temp6 LIKE sy-tabix.
    temp6 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp5>.
    sy-tabix = temp6.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp21>-x + 5 act = <temp5>-x ).
    FIELD-SYMBOLS <temp23> LIKE LINE OF ls_before-t_element.
    DATA temp24 LIKE sy-tabix.
    temp24 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp23>.
    sy-tabix = temp24.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp7> LIKE LINE OF ls_form-t_element.
    DATA temp8 LIKE sy-tabix.
    temp8 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp7>.
    sy-tabix = temp8.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp23>-y + 5 act = <temp7>-y ).
  ENDMETHOD.

  METHOD drag_a_row.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    ls_before = form( ).
    " the first row behind the third
    DATA temp25 TYPE string_table.
    CLEAR temp25.
    INSERT `0` INTO TABLE temp25.
    INSERT `2` INTO TABLE temp25.
    INSERT `After` INTO TABLE temp25.
    mo_test->event( val   = `MOVE`
                    t_arg = temp25 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp27> LIKE LINE OF ls_before-t_element.
    DATA temp28 LIKE sy-tabix.
    temp28 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 2 ASSIGNING <temp27>.
    sy-tabix = temp28.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp9> LIKE LINE OF ls_form-t_element.
    DATA temp10 LIKE sy-tabix.
    temp10 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp9>.
    sy-tabix = temp10.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp27> act = <temp9> ).
    FIELD-SYMBOLS <temp29> LIKE LINE OF ls_before-t_element.
    DATA temp30 LIKE sy-tabix.
    temp30 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 3 ASSIGNING <temp29>.
    sy-tabix = temp30.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp11> LIKE LINE OF ls_form-t_element.
    DATA temp12 LIKE sy-tabix.
    temp12 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp11>.
    sy-tabix = temp12.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp29> act = <temp11> ).
    FIELD-SYMBOLS <temp31> LIKE LINE OF ls_before-t_element.
    DATA temp32 LIKE sy-tabix.
    temp32 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp31>.
    sy-tabix = temp32.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp13> LIKE LINE OF ls_form-t_element.
    DATA temp14 LIKE sy-tabix.
    temp14 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp13>.
    sy-tabix = temp14.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp31> act = <temp13> ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).
    " and back to the top: before the first
    DATA temp33 TYPE string_table.
    CLEAR temp33.
    INSERT `2` INTO TABLE temp33.
    INSERT `0` INTO TABLE temp33.
    INSERT `Before` INTO TABLE temp33.
    mo_test->event( val   = `MOVE`
                    t_arg = temp33 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element act = form( )-t_element ).
    " onto itself is no move
    DATA temp35 TYPE string_table.
    CLEAR temp35.
    INSERT `1` INTO TABLE temp35.
    INSERT `1` INTO TABLE temp35.
    INSERT `After` INTO TABLE temp35.
    mo_test->event( val   = `MOVE`
                    t_arg = temp35 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element act = form( )-t_element ).
    DATA temp4 TYPE xsdboolean.
    temp4 = boolc( mo_test->view_xml( ) CS `<dnd:DragDropInfo` ).
    cl_abap_unit_assert=>assert_true( temp4 ).
  ENDMETHOD.

  METHOD undo_and_redo.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_after TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    ls_before = form( ).
    " a selection is no step
    DATA temp37 TYPE string_table.
    CLEAR temp37.
    INSERT `3` INTO TABLE temp37.
    mo_test->event( val   = `SELECT`
                    t_arg = temp37 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).

    DATA temp39 TYPE string_table.
    CLEAR temp39.
    INSERT `3` INTO TABLE temp39.
    mo_test->event( val   = `DELETE`
                    t_arg = temp39 ).
    mo_test->event( `ADD_TEXT` ).
    ls_after = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_REDO` ) ).

    " two steps back: the form as it was, and the deleted element selected
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 1 act = lines( form( )-t_element ) ).
    mo_test->event( `UNDO_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/3/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_REDO` ) ).
    " nothing left to take back
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).

    " and forward again
    mo_test->event( `REDO` ).
    mo_test->event( `REDO_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_after act = form( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_REDO` ) ).

    " a new step ends what could be done again
    mo_test->event( `UNDO` ).
    mo_test->event( `ADD_LINE` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_REDO` ) ).
    " the other layout is a step too, and comes back with its pane
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    cl_abap_unit_assert=>assert_true( form( )-absolute ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_false( form( )-absolute ).
    DATA temp5 TYPE xsdboolean.
    temp5 = boolc( mo_test->view_xml( ) CS `<core:HTML` ).
    cl_abap_unit_assert=>assert_true( temp5 ).
  ENDMETHOD.

  METHOD undo_of_what_was_typed.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    ls_before = form( ).
    " typed and applied: one step
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Renamed` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Renamed` act = element( 1 )-name ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
    FIELD-SYMBOLS <temp41> LIKE LINE OF ls_before-t_element.
    DATA temp42 LIKE sy-tabix.
    temp42 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp41>.
    sy-tabix = temp42.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp41>-name act = mo_test->model( `/MS_EDIT/NAME` ) ).

    " typed and not applied yet when the button is pressed: that is the
    " step it takes back
    mo_test->set_model( path = `/MS_HEAD/TITLE`
                        val  = `Another title` ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
    mo_test->event( `REDO` ).
    cl_abap_unit_assert=>assert_equals( exp = `Another title` act = form( )-title ).
  ENDMETHOD.

  METHOD undo_starts_with_a_form.
    " a sample is another form: its history starts with it
    mo_test->event( `ADD_TEXT` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    DATA temp43 TYPE string_table.
    CLEAR temp43.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery INTO TABLE temp43.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp43 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    " New is a step of it: a click on the wrong button loses nothing
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery )-t_element
                                        act = form( )-t_element ).
  ENDMETHOD.

  METHOD pane_of_element_or_form.
    DATA lv_view TYPE string.
    " the properties of the element first, those of the form on the switch -
    " both are in the view
    lv_view = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_equals( exp = `ELEMENT` act = mo_test->model( `/MV_PANE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_PANE/ELEMENT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_PANE/FORM` ) ).
    DATA temp6 TYPE xsdboolean.
    temp6 = boolc( lv_view CS `Position and size` ).
    cl_abap_unit_assert=>assert_true( temp6 ).
    DATA temp7 TYPE xsdboolean.
    temp7 = boolc( lv_view CS `Header and footer` ).
    cl_abap_unit_assert=>assert_true( temp7 ).

    mo_test->set_model( path = `/MV_PANE`
                        val  = `FORM` ).
    mo_test->event( `PANE` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_PANE/ELEMENT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_PANE/FORM` ) ).

    " an element that is selected or added shows its properties
    DATA temp45 TYPE string_table.
    CLEAR temp45.
    INSERT `1` INTO TABLE temp45.
    mo_test->event( val   = `SELECT`
                    t_arg = temp45 ).
    cl_abap_unit_assert=>assert_equals( exp = `ELEMENT` act = mo_test->model( `/MV_PANE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_PANE/ELEMENT` ) ).
    mo_test->set_model( path = `/MV_PANE`
                        val  = `FORM` ).
    mo_test->event( `PANE` ).
    mo_test->event( `ADD_LINE` ).
    cl_abap_unit_assert=>assert_equals( exp = `ELEMENT` act = mo_test->model( `/MV_PANE` ) ).
    " a line has a look and a place, no conditions of a text
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/LOOK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/COLOR` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/MORE` ) ).
    mo_test->event( `ADD_PAGE_BREAK` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/LOOK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/PLACE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/MORE` ) ).
  ENDMETHOD.

  METHOD colour_is_picked.
    DATA lv_text TYPE i.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp47 TYPE string_table.
    CLEAR temp47.
    DATA temp15 LIKE LINE OF temp47.
    temp15 = |{ lv_text - 1 }|.
    INSERT temp15 INTO TABLE temp47.
    mo_test->event( val   = `SELECT`
                    t_arg = temp47 ).
    " the palette opens next to the field
    DATA temp49 TYPE string_table.
    CLEAR temp49.
    INSERT `COLOR` INTO TABLE temp49.
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = temp49 ).
    DATA temp8 TYPE xsdboolean.
    temp8 = boolc( mo_test->popover_xml( ) CS `<ColorPalette` ).
    cl_abap_unit_assert=>assert_true( temp8 ).
    DATA temp9 TYPE xsdboolean.
    temp9 = boolc( mo_test->view_xml( ) CS `id="color_color"` ).
    cl_abap_unit_assert=>assert_true( temp9 ).

    " a colour as the palette says it, as the picker says it, and none
    DATA temp51 TYPE string_table.
    CLEAR temp51.
    INSERT `COLOR` INTO TABLE temp51.
    INSERT `#c00000` INTO TABLE temp51.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp51 ).
    cl_abap_unit_assert=>assert_equals( exp = `C00000` act = element( lv_text )-color ).
    cl_abap_unit_assert=>assert_equals( exp = `C00000` act = mo_test->model( `/MS_EDIT/COLOR` ) ).
    DATA temp53 TYPE string_table.
    CLEAR temp53.
    INSERT `COLOR` INTO TABLE temp53.
    INSERT `rgb(0, 112, 242)` INTO TABLE temp53.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp53 ).
    cl_abap_unit_assert=>assert_equals( exp = `0070F2` act = element( lv_text )-color ).
    DATA temp55 TYPE string_table.
    CLEAR temp55.
    INSERT `COLOR` INTO TABLE temp55.
    INSERT `#abc` INTO TABLE temp55.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp55 ).
    cl_abap_unit_assert=>assert_equals( exp = `AABBCC` act = element( lv_text )-color ).
    " what is no colour changes nothing
    DATA temp57 TYPE string_table.
    CLEAR temp57.
    INSERT `COLOR` INTO TABLE temp57.
    INSERT `gold` INTO TABLE temp57.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp57 ).
    cl_abap_unit_assert=>assert_equals( exp = `AABBCC` act = element( lv_text )-color ).
    DATA temp59 TYPE string_table.
    CLEAR temp59.
    INSERT `COLOR` INTO TABLE temp59.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp59 ).
    cl_abap_unit_assert=>assert_initial( element( lv_text )-color ).
    " the picked colour prints
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD keys_are_bound.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    DATA lv_response TYPE string.
    " on the class the keys are the code editor's
    DATA temp61 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp61 TYPE /z2ui5/cl_pdf_editor.
    lo_fresh = /z2ui5/cl_ui5_test=>start( temp61 ).
    DATA temp10 TYPE xsdboolean.
    temp10 = boolc( lo_fresh->response( ) CS `KEYBOARD_SHORTCUT` ).
    cl_abap_unit_assert=>assert_false( temp10 ).
    " with the elements on screen they are the form's
    lo_fresh->set_model( path = `/MV_TAB`
                         val  = `ELEMENTS` ).
    lo_fresh->event( `TAB` ).
    lv_response = lo_fresh->response( ).
    DATA temp11 TYPE xsdboolean.
    temp11 = boolc( lv_response CS `KEYBOARD_SHORTCUT` ).
    cl_abap_unit_assert=>assert_true( temp11 ).
    DATA temp12 TYPE xsdboolean.
    temp12 = boolc( lv_response CS `UNDO_KEY` ).
    cl_abap_unit_assert=>assert_true( temp12 ).
    DATA temp13 TYPE xsdboolean.
    temp13 = boolc( lv_response CS `DUPLICATE_KEY` ).
    cl_abap_unit_assert=>assert_true( temp13 ).
    " once, not with every roundtrip
    lo_fresh->event( `ADD_TEXT` ).
    DATA temp14 TYPE xsdboolean.
    temp14 = boolc( lo_fresh->response( ) CS `KEYBOARD_SHORTCUT` ).
    cl_abap_unit_assert=>assert_false( temp14 ).
    " a dialog has a text of its own: the keys are free while it is open
    lo_fresh->event( `PASTE` ).
    lv_response = lo_fresh->response( ).
    DATA temp15 TYPE xsdboolean.
    temp15 = boolc( lv_response CS `KEYBOARD_SHORTCUT` ).
    cl_abap_unit_assert=>assert_true( temp15 ).
    DATA temp16 TYPE xsdboolean.
    temp16 = boolc( lv_response CS `UNDO_KEY` ).
    cl_abap_unit_assert=>assert_false( temp16 ).
    lo_fresh->event( `POPUP_CLOSED` ).
    DATA temp17 TYPE xsdboolean.
    temp17 = boolc( lo_fresh->response( ) CS `UNDO_KEY` ).
    cl_abap_unit_assert=>assert_true( temp17 ).
  ENDMETHOD.

  METHOD samples_with_a_printout.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_first TYPE string.
    " the dialog lists every sample and prints the selected one
    mo_test->event( `SAMPLES` ).
    DATA temp62 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp62 ?= mo_test->app( ).
    lo_app = temp62.
    cl_abap_unit_assert=>assert_equals( exp = lines( /z2ui5/cl_pdf_samples=>list( ) ) act = lines( lo_app->mt_gallery ) ).
    cl_abap_unit_assert=>assert_equals( exp = 18 act = lines( lo_app->mt_gallery ) ).
    DATA temp18 TYPE xsdboolean.
    temp18 = boolc( mo_test->popup_xml( ) CS `SAMPLE_OPEN` ).
    cl_abap_unit_assert=>assert_true( temp18 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_GALLERY/0/SELECTED` ) ).
    lv_first = mo_test->model( `/MV_GALLERY` ).
    DATA temp19 TYPE xsdboolean.
    temp19 = boolc( lv_first CS `src="data:application/pdf;base64,JVBERi0x` ).
    cl_abap_unit_assert=>assert_true( temp19 ).

    " another one: another printout, and nothing of the form on screen changes
    DATA temp63 TYPE string_table.
    CLEAR temp63.
    INSERT `1` INTO TABLE temp63.
    mo_test->event( val   = `SAMPLE_PICK`
                    t_arg = temp63 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_GALLERY/0/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_GALLERY/1/SELECTED` ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_first act = mo_test->model( `/MV_GALLERY` ) ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( /z2ui5/cl_pdf_samples=>cs_id-delivery )-t_element
                                        act = form( )-t_element ).

    " Open takes it
    DATA temp65 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp65 ?= mo_test->app( ).
    lo_app = temp65.
    FIELD-SYMBOLS <temp66> LIKE LINE OF lo_app->mt_gallery.
    DATA temp67 LIKE sy-tabix.
    temp67 = sy-tabix.
    READ TABLE lo_app->mt_gallery INDEX 2 ASSIGNING <temp66>.
    sy-tabix = temp67.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lv_first = <temp66>-id.
    mo_test->event( `SAMPLE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>form( lv_first )-t_element
                                        act = form( )-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
  ENDMETHOD.

  METHOD field_out_of_the_menu.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    DATA lv_before TYPE string.
    DATA lv_path TYPE string.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp68 TYPE string_table.
    CLEAR temp68.
    DATA temp16 LIKE LINE OF temp68.
    temp16 = |{ lv_text - 1 }|.
    INSERT temp16 INTO TABLE temp68.
    mo_test->event( val   = `SELECT`
                    t_arg = temp68 ).
    " a text is offered the values of the class
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/INSERT` ) ).
    DATA temp70 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp70 ?= mo_test->app( ).
    lo_app = temp70.
    cl_abap_unit_assert=>assert_not_initial( lo_app->mt_insert ).
    FIELD-SYMBOLS <temp71> LIKE LINE OF lo_app->mt_insert.
    DATA temp72 LIKE sy-tabix.
    temp72 = sy-tabix.
    READ TABLE lo_app->mt_insert INDEX 2 ASSIGNING <temp71>.
    sy-tabix = temp72.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lv_path = <temp71>-path.
    FIELD-SYMBOLS <temp73> LIKE LINE OF lo_app->mt_insert.
    DATA temp74 LIKE sy-tabix.
    temp74 = sy-tabix.
    READ TABLE lo_app->mt_insert INDEX 2 ASSIGNING <temp73>.
    sy-tabix = temp74.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabapdoc_cl_adoc_pdf_form=>cs_field_kind-value
                                        act = <temp73>-kind ).
    lv_before = element( lv_text )-text.
    DATA temp75 TYPE string_table.
    CLEAR temp75.
    INSERT `1` INTO TABLE temp75.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = temp75 ).
    cl_abap_unit_assert=>assert_equals( exp = |{ lv_before }\{{ lv_path }\}| act = element( lv_text )-text ).
    DATA temp20 TYPE xsdboolean.
    temp20 = boolc( mo_test->view_xml( ) CS `FIELD_INSERT` ).
    cl_abap_unit_assert=>assert_true( temp20 ).
    " a box has no text to put a field into
    mo_test->event( `ADD_RECT` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/INSERT` ) ).
  ENDMETHOD.

  METHOD bold_and_italic.
    DATA lv_index TYPE i.
    mo_test->event( `ADD_TEXT` ).
    lv_index = lines( form( )-t_element ).
    DO lv_index TIMES.
      IF element( sy-index )-text = `Text` AND element( sy-index )-name IS INITIAL.
        lv_index = sy-index.
        EXIT.
      ENDIF.
    ENDDO.
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica` act = mo_test->model( `/MS_EDIT/FAMILY` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_EDIT/BOLD` ) ).

    mo_test->set_model( path = `/MS_EDIT/BOLD`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica-Bold` act = element( lv_index )-font ).
    mo_test->set_model( path = `/MS_EDIT/ITALIC`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica-BoldOblique` act = element( lv_index )-font ).
    " Times has names of its own
    mo_test->set_model( path = `/MS_EDIT/FAMILY`
                        val  = `Times` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Times-BoldItalic` act = element( lv_index )-font ).
    mo_test->set_model( path = `/MS_EDIT/BOLD`
                        val  = abap_false ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Times-Italic` act = element( lv_index )-font ).
    mo_test->set_model( path = `/MS_EDIT/ITALIC`
                        val  = abap_false ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Times-Roman` act = element( lv_index )-font ).
    cl_abap_unit_assert=>assert_equals( exp = `Times` act = mo_test->model( `/MS_EDIT/FAMILY` ) ).
    mo_test->set_model( path = `/MS_EDIT/FAMILY`
                        val  = `Courier` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Courier` act = element( lv_index )-font ).
    " and it prints
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD block_moves_its_rows_in.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_block TYPE i.
    DATA lv_text TYPE i.
    " a block, and a text printed once per row of it
    mo_test->event( `ADD_REPEAT` ).
    lv_block = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-repeat ).
    mo_test->event( `ADD_TEXT` ).
    lv_text = lv_block + 1.
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/INDENT| ) ).
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = element( lv_block )-name ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/INDENT| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( |/MT_LIST/{ lv_block - 1 }/INDENT| ) ).
    " and it is offered what a row of the block's table has
    DATA temp77 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp77 ?= mo_test->app( ).
    lo_app = temp77.
    DATA temp21 TYPE xsdboolean.
    DATA temp1 LIKE sy-subrc.
    READ TABLE lo_app->mt_insert WITH KEY kind = zabapdoc_cl_adoc_pdf_form=>cs_field_kind-column TRANSPORTING NO FIELDS.
    temp1 = sy-subrc.
    temp21 = boolc( temp1 = 0 ).
    cl_abap_unit_assert=>assert_true( temp21 ).
  ENDMETHOD.

  METHOD several_rows_at_once.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    ls_before = form( ).
    " the list with a box on every row
    DATA temp22 TYPE xsdboolean.
    temp22 = boolc( mo_test->view_xml( ) CS `SingleSelectMaster` ).
    cl_abap_unit_assert=>assert_true( temp22 ).
    mo_test->set_model( path = `/MV_MULTI`
                        val  = abap_true ).
    mo_test->event( `MULTI` ).
    DATA temp23 TYPE xsdboolean.
    temp23 = boolc( mo_test->view_xml( ) CS `MultiSelect` ).
    cl_abap_unit_assert=>assert_true( temp23 ).
    DATA temp24 TYPE xsdboolean.
    temp24 = boolc( mo_test->view_xml( ) CS `MULTI_DELETE` ).
    cl_abap_unit_assert=>assert_true( temp24 ).

    " two ticked rows are duplicated: each copy behind its element
    mo_test->set_model( path = `/MT_LIST/0/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/2/MARK`
                        val  = abap_true ).
    " a click on a row shows its properties and keeps the ticks
    DATA temp78 TYPE string_table.
    CLEAR temp78.
    INSERT `4` INTO TABLE temp78.
    mo_test->event( val   = `SELECT`
                    t_arg = temp78 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/MARK` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/1/MARK` ) ).
    mo_test->event( `MULTI_DUPLICATE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) + 2 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp80> LIKE LINE OF ls_before-t_element.
    DATA temp81 LIKE sy-tabix.
    temp81 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp80>.
    sy-tabix = temp81.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp17> LIKE LINE OF ls_form-t_element.
    DATA temp18 LIKE sy-tabix.
    temp18 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp17>.
    sy-tabix = temp18.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = |{ <temp80>-name } copy| act = <temp17>-name ).
    FIELD-SYMBOLS <temp82> LIKE LINE OF ls_before-t_element.
    DATA temp83 LIKE sy-tabix.
    temp83 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 3 ASSIGNING <temp82>.
    sy-tabix = temp83.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp19> LIKE LINE OF ls_form-t_element.
    DATA temp20 LIKE sy-tabix.
    temp20 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 5 ASSIGNING <temp19>.
    sy-tabix = temp20.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = |{ <temp82>-name } copy| act = <temp19>-name ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/0/MARK` ) ).

    " and the two copies are deleted together
    mo_test->set_model( path = `/MT_LIST/1/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/4/MARK`
                        val  = abap_true ).
    mo_test->event( `MULTI_DELETE` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before-t_element act = form( )-t_element ).
    " one step back gives both of them back
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = form( )-t_element ).
  ENDMETHOD.

  METHOD copy_into_another_form.
    DATA ls_copied TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_PASTE` ) ).
    DATA temp84 TYPE string_table.
    CLEAR temp84.
    INSERT `1` INTO TABLE temp84.
    mo_test->event( val   = `SELECT`
                    t_arg = temp84 ).
    ls_copied = element( 2 ).
    mo_test->event( `COPY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_PASTE` ) ).
    " a copy is no step of the history
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).

    " a new form, and the element is still there to paste
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_PASTE` ) ).
    mo_test->event( `PASTE_ELEMENTS` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp86> LIKE LINE OF ls_form-t_element.
    DATA temp87 LIKE sy-tabix.
    temp87 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp86>.
    sy-tabix = temp87.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = ls_copied act = <temp86> ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    " and once more, behind it
    mo_test->event( `PASTE_ELEMENTS` ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = lines( form( )-t_element ) ).
  ENDMETHOD.

  METHOD placeholder_is_declared.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp88 TYPE string_table.
    CLEAR temp88.
    DATA temp21 LIKE LINE OF temp88.
    temp21 = |{ lv_text - 1 }|.
    INSERT temp21 INTO TABLE temp88.
    mo_test->event( val   = `SELECT`
                    t_arg = temp88 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).
    " two placeholders the class does not have, one of them with a format
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Route {ROUTE}, {FREIGHT:amount:WAERS} and {ROUTE}` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).

    mo_test->event( `DECLARE` ).
    DATA temp90 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp90 ?= mo_test->app( ).
    lo_app = temp90.
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lo_app->mv_definition sub = `    DATA route TYPE string.` ) ).
    DATA temp25 TYPE xsdboolean.
    temp25 = boolc( lo_app->mv_definition CS `    DATA freight TYPE string.` ).
    cl_abap_unit_assert=>assert_true( temp25 ).
    " still the definition of a class, with the attributes in its public section
    cl_abap_unit_assert=>assert_initial( zabapdoc_cl_adoc_pdf_source=>check( lo_app->mv_definition ) ).
    DATA temp26 TYPE xsdboolean.
    temp26 = boolc( field_index( path = `ROUTE`
kind = zabapdoc_cl_adoc_pdf_form=>cs_field_kind-value ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp26 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).
  ENDMETHOD.

  METHOD canvas_click_selects.
    DATA lv_name TYPE string.
    " a drawn form: the canvas says which row was clicked, counted from 0
    DATA temp91 TYPE string_table.
    CLEAR temp91.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery_canvas INTO TABLE temp91.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp91 ).
    DATA temp27 TYPE xsdboolean.
    temp27 = boolc( mo_test->view_xml( ) CS `CANVAS_SELECT` ).
    cl_abap_unit_assert=>assert_true( temp27 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    lv_name = element( 4 )-name.
    DATA temp93 TYPE string_table.
    CLEAR temp93.
    INSERT `3` INTO TABLE temp93.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp93 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/3/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_name act = mo_test->model( `/MS_EDIT/NAME` ) ).
    " and the canvas is told which row the list has selected
    cl_abap_unit_assert=>assert_equals( exp = `3` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    DATA temp95 TYPE string_table.
    CLEAR temp95.
    INSERT `5` INTO TABLE temp95.
    mo_test->event( val   = `SELECT`
                    t_arg = temp95 ).
    cl_abap_unit_assert=>assert_equals( exp = `5` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    DATA temp97 TYPE string_table.
    CLEAR temp97.
    INSERT `3` INTO TABLE temp97.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp97 ).
    " a selection is no step, and no draft
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    DATA temp28 TYPE xsdboolean.
    temp28 = boolc( mo_test->response( ) CS `STORE_DATA` ).
    cl_abap_unit_assert=>assert_false( temp28 ).

    " what was dragged comes with the click: the rows first, then the selection
    mo_test->set_model( path = `/MT_DESIGN/1/Y`
                        val  = `123.00` ).
    DATA temp99 TYPE string_table.
    CLEAR temp99.
    INSERT `1` INTO TABLE temp99.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp99 ).
    cl_abap_unit_assert=>assert_equals( exp = 123 act = element( 2 )-y ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/1/SELECTED` ) ).
    " a row that is not there selects nothing else
    DATA temp101 TYPE string_table.
    CLEAR temp101.
    INSERT `99` INTO TABLE temp101.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp101 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/1/SELECTED` ) ).
  ENDMETHOD.

  METHOD hidden_for_a_while.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    DATA lv_before TYPE string.
    DATA lv_hidden TYPE string.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://show` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/EYE| ) ).

    " the eye of a row: the element stays, and the printout is another one
    DATA temp103 TYPE string_table.
    CLEAR temp103.
    DATA temp22 LIKE LINE OF temp103.
    temp22 = |{ lv_text - 1 }|.
    INSERT temp22 INTO TABLE temp103.
    mo_test->event( val   = `HIDE`
                    t_arg = temp103 ).
    cl_abap_unit_assert=>assert_true( element( lv_text )-hidden ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://hide` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/EYE| ) ).
    DATA temp29 TYPE xsdboolean.
    temp29 = boolc( mo_test->model( |/MT_LIST/{ lv_text - 1 }/INFO| ) CS `(hidden)` ).
    cl_abap_unit_assert=>assert_true( temp29 ).
    lv_hidden = mo_test->model( `/MV_PREVIEW` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = lv_hidden ).
    " the form says so, and so does the class that is exported
    DATA temp105 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp105 ?= mo_test->app( ).
    lo_app = temp105.
    DATA temp30 TYPE xsdboolean.
    temp30 = boolc( lo_app->code( ) CS `<HIDDEN>` ).
    cl_abap_unit_assert=>assert_true( temp30 ).

    " once more, and it is printed again; both are steps of the history
    DATA temp106 TYPE string_table.
    CLEAR temp106.
    DATA temp23 LIKE LINE OF temp106.
    temp23 = |{ lv_text - 1 }|.
    INSERT temp23 INTO TABLE temp106.
    mo_test->event( val   = `HIDE`
                    t_arg = temp106 ).
    cl_abap_unit_assert=>assert_false( element( lv_text )-hidden ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    mo_test->event( `UNDO` ).
    cl_abap_unit_assert=>assert_true( element( lv_text )-hidden ).
  ENDMETHOD.

  METHOD hidden_on_the_canvas.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp108 TYPE string_table.
    CLEAR temp108.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery_canvas INTO TABLE temp108.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp108 ).
    ls_before = form( ).
    DATA temp110 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp110 ?= mo_test->app( ).
    lo_app = temp110.
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) act = lines( lo_app->mt_design ) ).

    " the canvas is not given what is hidden - the second and the last element
    DATA temp111 TYPE string_table.
    CLEAR temp111.
    INSERT `1` INTO TABLE temp111.
    mo_test->event( val   = `HIDE`
                    t_arg = temp111 ).
    DATA temp113 TYPE string_table.
    CLEAR temp113.
    DATA temp24 LIKE LINE OF temp113.
    temp24 = |{ lines( ls_before-t_element ) - 1 }|.
    INSERT temp24 INTO TABLE temp113.
    mo_test->event( val   = `HIDE`
                    t_arg = temp113 ).
    DATA temp115 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp115 ?= mo_test->app( ).
    lo_app = temp115.
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 2 act = lines( lo_app->mt_design ) ).
    FIELD-SYMBOLS <temp116> LIKE LINE OF lo_app->mt_design.
    DATA temp117 LIKE sy-tabix.
    temp117 = sy-tabix.
    READ TABLE lo_app->mt_design INDEX 2 ASSIGNING <temp116>.
    sy-tabix = temp117.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `3` act = <temp116>-id ).

    " a drag on the canvas: every element is still there, at its place
    mo_test->set_model( path = `/MT_DESIGN/1/Y`
                        val  = `123.00` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp118> LIKE LINE OF ls_form-t_element.
    DATA temp119 LIKE sy-tabix.
    temp119 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp118>.
    sy-tabix = temp119.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 123 act = <temp118>-y ).
    FIELD-SYMBOLS <temp120> LIKE LINE OF ls_form-t_element.
    DATA temp121 LIKE sy-tabix.
    temp121 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp120>.
    sy-tabix = temp121.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp120>-hidden ).
    FIELD-SYMBOLS <temp122> LIKE LINE OF ls_before-t_element.
    DATA temp123 LIKE sy-tabix.
    temp123 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 2 ASSIGNING <temp122>.
    sy-tabix = temp123.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp25> LIKE LINE OF ls_form-t_element.
    DATA temp26 LIKE sy-tabix.
    temp26 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp25>.
    sy-tabix = temp26.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp122>-name act = <temp25>-name ).
    FIELD-SYMBOLS <temp124> LIKE LINE OF ls_form-t_element.
    DATA temp125 LIKE sy-tabix.
    temp125 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lines( ls_form-t_element ) ASSIGNING <temp124>.
    sy-tabix = temp125.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp124>-hidden ).
    FIELD-SYMBOLS <temp126> LIKE LINE OF ls_before-t_element.
    DATA temp127 LIKE sy-tabix.
    temp127 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 1 ASSIGNING <temp126>.
    sy-tabix = temp127.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp27> LIKE LINE OF ls_form-t_element.
    DATA temp28 LIKE sy-tabix.
    temp28 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp27>.
    sy-tabix = temp28.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp126> act = <temp27> ).

    " a hidden element that is selected is no row of the canvas
    DATA temp128 TYPE string_table.
    CLEAR temp128.
    INSERT `1` INTO TABLE temp128.
    mo_test->event( val   = `SELECT`
                    t_arg = temp128 ).
    cl_abap_unit_assert=>assert_equals( exp = `-1` act = mo_test->model( `/MV_CANVAS_ROW` ) ).
    DATA temp130 TYPE string_table.
    CLEAR temp130.
    INSERT `2` INTO TABLE temp130.
    mo_test->event( val   = `SELECT`
                    t_arg = temp130 ).
    cl_abap_unit_assert=>assert_equals( exp = `1` act = mo_test->model( `/MV_CANVAS_ROW` ) ).

    " a click on the second element of the canvas is the third of the form
    DATA temp132 TYPE string_table.
    CLEAR temp132.
    INSERT `1` INTO TABLE temp132.
    mo_test->event( val   = `CANVAS_SELECT`
                    t_arg = temp132 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).

    " an element removed on the canvas is gone, a hidden one is not
    DATA temp134 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp134 ?= mo_test->app( ).
    lo_app = temp134.
    DATA temp135 TYPE /z2ui5/cl_pdf_editor=>ty_t_design.
    CLEAR temp135.
    FIELD-SYMBOLS <temp29> LIKE LINE OF lo_app->mt_design.
    DATA temp30 LIKE sy-tabix.
    temp30 = sy-tabix.
    READ TABLE lo_app->mt_design INDEX 1 ASSIGNING <temp29>.
    sy-tabix = temp30.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    INSERT <temp29> INTO TABLE temp135.
    mo_test->set_model( path = `/MT_DESIGN`
                        val  = temp135 ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp137> LIKE LINE OF ls_form-t_element.
    DATA temp138 LIKE sy-tabix.
    temp138 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp137>.
    sy-tabix = temp138.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_false( <temp137>-hidden ).
    FIELD-SYMBOLS <temp139> LIKE LINE OF ls_form-t_element.
    DATA temp140 LIKE sy-tabix.
    temp140 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp139>.
    sy-tabix = temp140.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp139>-hidden ).
    FIELD-SYMBOLS <temp141> LIKE LINE OF ls_form-t_element.
    DATA temp142 LIKE sy-tabix.
    temp142 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp141>.
    sy-tabix = temp142.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp141>-hidden ).
  ENDMETHOD.

  METHOD printed_when_it_changed.
    DATA lv_before TYPE string.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    " a form that does not print says so when it is printed - and a
    " selection prints nothing anew: it says nothing
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `no colour` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).
    DATA temp143 TYPE string_table.
    CLEAR temp143.
    INSERT `3` INTO TABLE temp143.
    mo_test->event( val   = `SELECT`
                    t_arg = temp143 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    mo_test->event( `UNDO` ).
    DATA temp145 TYPE string_table.
    CLEAR temp145.
    INSERT `3` INTO TABLE temp145.
    mo_test->event( val   = `SELECT`
                    t_arg = temp145 ).

    " what was typed and comes with a tab is in the form, and so in the
    " printout and in the list
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Typed, then the tab` ).
    mo_test->set_model( path = `/MS_HEAD/TITLE`
                        val  = `Another title` ).
    mo_test->set_model( path = `/MV_PANE`
                        val  = `FORM` ).
    mo_test->event( `PANE` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Typed, then the tab` act = mo_test->model( `/MT_LIST/3/TITLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_UNDO` ) ).

    " the header and the footer are a row above the list
    DATA temp31 TYPE xsdboolean.
    temp31 = boolc( mo_test->model( `/MV_HEAD_INFO` ) CS `Page {page} of {pages}` ).
    cl_abap_unit_assert=>assert_true( temp31 ).
    mo_test->set_model( path = `/MV_PANE`
                        val  = `ELEMENT` ).
    mo_test->event( `PANE` ).
    mo_test->event( `PANE_FORM` ).
    cl_abap_unit_assert=>assert_equals( exp = `FORM` act = mo_test->model( `/MV_PANE` ) ).
  ENDMETHOD.

  METHOD sample_values_of_the_user.
    DATA lv_before TYPE string.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp32 TYPE xsdboolean.
    temp32 = boolc( mo_test->popup_xml( ) CS `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_true( temp32 ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = mo_test->model( `/MT_SAMPLE/0/PATH` ) ).

    " a value of the user's is what the printout and the canvas show
    mo_test->set_model( path = `/MT_SAMPLE/0/VALUE`
                        val  = `A very long delivery number` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    DATA temp147 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp147 ?= mo_test->app( ).
    lo_app = temp147.
    FIELD-SYMBOLS <temp148> LIKE LINE OF lo_app->mt_value.
    DATA temp149 LIKE sy-tabix.
    temp149 = sy-tabix.
    READ TABLE lo_app->mt_value INDEX 1 ASSIGNING <temp148>.
    sy-tabix = temp149.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `A very long delivery number` act = <temp148>-value ).
    " it is no part of the form: no step of the history
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    " and it stays over other events
    mo_test->event( `ADD_LINE` ).
    DATA temp150 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp150 ?= mo_test->app( ).
    lo_app = temp150.
    FIELD-SYMBOLS <temp151> LIKE LINE OF lo_app->mt_value.
    DATA temp152 LIKE sy-tabix.
    temp152 = sy-tabix.
    READ TABLE lo_app->mt_value INDEX 1 ASSIGNING <temp151>.
    sy-tabix = temp152.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `A very long delivery number` act = <temp151>-value ).
    mo_test->event( `UNDO` ).

    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->event( `SAMPLE_RESET` ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD field_as_an_amount.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    DATA lv_path TYPE string.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp153 TYPE string_table.
    CLEAR temp153.
    DATA temp31 LIKE LINE OF temp153.
    temp31 = |{ lv_text - 1 }|.
    INSERT temp31 INTO TABLE temp153.
    mo_test->event( val   = `SELECT`
                    t_arg = temp153 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/REF` ) ).
    " an amount asks for the field of its currency
    mo_test->set_model( path = `/MV_FIELD_FORMAT`
                        val  = `amount` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/REF` ) ).
    DATA temp155 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp155 ?= mo_test->app( ).
    lo_app = temp155.
    FIELD-SYMBOLS <temp156> LIKE LINE OF lo_app->mt_insert.
    DATA temp157 LIKE sy-tabix.
    temp157 = sy-tabix.
    READ TABLE lo_app->mt_insert INDEX 1 ASSIGNING <temp156>.
    sy-tabix = temp157.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lv_path = <temp156>-path.

    mo_test->set_model( path = `/MV_FIELD_REF`
                        val  = `WAERS` ).
    DATA temp158 TYPE string_table.
    CLEAR temp158.
    INSERT `0` INTO TABLE temp158.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = temp158 ).
    DATA temp33 TYPE xsdboolean.
    temp33 = boolc( element( lv_text )-text CS |\{{ lv_path }:amount:WAERS\}| ).
    cl_abap_unit_assert=>assert_true( temp33 ).
    " without one it is a number
    mo_test->set_model( path = `/MV_FIELD_REF`
                        val  = `` ).
    DATA temp160 TYPE string_table.
    CLEAR temp160.
    INSERT `0` INTO TABLE temp160.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = temp160 ).
    DATA temp34 TYPE xsdboolean.
    temp34 = boolc( element( lv_text )-text CS |\{{ lv_path }:number:2\}| ).
    cl_abap_unit_assert=>assert_true( temp34 ).
    " a date is a date
    mo_test->set_model( path = `/MV_FIELD_FORMAT`
                        val  = `date` ).
    DATA temp162 TYPE string_table.
    CLEAR temp162.
    INSERT `0` INTO TABLE temp162.
    mo_test->event( val   = `FIELD_INSERT`
                    t_arg = temp162 ).
    DATA temp35 TYPE xsdboolean.
    temp35 = boolc( element( lv_text )-text CS |\{{ lv_path }:date\}| ).
    cl_abap_unit_assert=>assert_true( temp35 ).
  ENDMETHOD.

  METHOD choices_of_a_condition.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_block TYPE i.
    " a condition names a value or a table of the class
    DATA temp164 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp164 ?= mo_test->app( ).
    lo_app = temp164.
    DATA temp36 TYPE xsdboolean.
    DATA temp2 LIKE sy-subrc.
    DATA temp3 LIKE sy-subrc.
    DATA temp4 LIKE sy-tabix.
    temp3 = sy-subrc.
    temp4 = sy-tabix.
    READ TABLE lo_app->mt_choice_cond WITH KEY path = `VBELN` TRANSPORTING NO FIELDS.
    temp2 = sy-subrc.
    sy-subrc = temp3.
    sy-tabix = temp4.
    temp36 = boolc( temp2 = 0 ).
    cl_abap_unit_assert=>assert_true( temp36 ).
    DATA temp37 TYPE xsdboolean.
    DATA temp5 LIKE sy-subrc.
    DATA temp6 LIKE sy-subrc.
    DATA temp7 LIKE sy-tabix.
    temp6 = sy-subrc.
    temp7 = sy-tabix.
    READ TABLE lo_app->mt_choice_cond WITH KEY path = `T_ITEMS` TRANSPORTING NO FIELDS.
    temp5 = sy-subrc.
    sy-subrc = temp6.
    sy-tabix = temp7.
    temp37 = boolc( temp5 = 0 ).
    cl_abap_unit_assert=>assert_true( temp37 ).
    DATA temp38 TYPE xsdboolean.
    DATA temp8 LIKE sy-subrc.
    DATA temp9 LIKE sy-subrc.
    DATA temp10 LIKE sy-tabix.
    temp9 = sy-subrc.
    temp10 = sy-tabix.
    READ TABLE lo_app->mt_choice_cond WITH KEY path = `MATNR` TRANSPORTING NO FIELDS.
    temp8 = sy-subrc.
    sy-subrc = temp9.
    sy-tabix = temp10.
    temp38 = boolc( temp8 = 0 ).
    cl_abap_unit_assert=>assert_false( temp38 ).
    cl_abap_unit_assert=>assert_initial( lo_app->mt_choice_block ).
    DATA temp39 TYPE xsdboolean.
    temp39 = boolc( mo_test->view_xml( ) CS `<ComboBox` ).
    cl_abap_unit_assert=>assert_true( temp39 ).
    " and an element is in one of the blocks the form has
    mo_test->event( `ADD_REPEAT` ).
    lv_block = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-repeat ).
    DATA temp165 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp165 ?= mo_test->app( ).
    lo_app = temp165.
    FIELD-SYMBOLS <temp166> LIKE LINE OF lo_app->mt_choice_block.
    DATA temp167 LIKE sy-tabix.
    temp167 = sy-tabix.
    READ TABLE lo_app->mt_choice_block INDEX 1 ASSIGNING <temp166>.
    sy-tabix = temp167.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = element( lv_block )-name act = <temp166>-path ).
  ENDMETHOD.

  METHOD dropped_onto_a_block.
    DATA lv_block TYPE i.
    DATA lv_name TYPE string.
    DATA lv_moved TYPE string.
    mo_test->event( `ADD_REPEAT` ).
    lv_block = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-repeat ).
    lv_name = element( lv_block )-name.
    " a row dropped onto the block is one of its elements, right behind it
    lv_moved = element( lv_block + 3 )-text.
    DATA temp168 TYPE string_table.
    CLEAR temp168.
    DATA temp32 LIKE LINE OF temp168.
    temp32 = |{ lv_block + 2 }|.
    INSERT temp32 INTO TABLE temp168.
    DATA temp33 LIKE LINE OF temp168.
    temp33 = |{ lv_block - 1 }|.
    INSERT temp33 INTO TABLE temp168.
    INSERT `On` INTO TABLE temp168.
    mo_test->event( val   = `MOVE`
                    t_arg = temp168 ).
    cl_abap_unit_assert=>assert_equals( exp = lv_name act = element( lv_block + 1 )-block ).
    cl_abap_unit_assert=>assert_equals( exp = lv_moved act = element( lv_block + 1 )-text ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_block }/INDENT| ) ).
    " onto anything else it lands behind it, and is in no block
    lv_moved = element( 1 )-name.
    DATA temp170 TYPE string_table.
    CLEAR temp170.
    INSERT `0` INTO TABLE temp170.
    DATA temp34 LIKE LINE OF temp170.
    temp34 = |{ lv_block + 2 }|.
    INSERT temp34 INTO TABLE temp170.
    INSERT `On` INTO TABLE temp170.
    mo_test->event( val   = `MOVE`
                    t_arg = temp170 ).
    cl_abap_unit_assert=>assert_equals( exp = lv_moved act = element( lv_block + 3 )-name ).
    cl_abap_unit_assert=>assert_initial( element( lv_block + 3 )-block ).
    DATA temp40 TYPE xsdboolean.
    temp40 = boolc( mo_test->view_xml( ) CS `OnOrBetween` ).
    cl_abap_unit_assert=>assert_true( temp40 ).
  ENDMETHOD.

  METHOD columns_in_the_pane.
    DATA lv_table TYPE i.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    DATA ls_after TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    DATA temp172 TYPE string_table.
    CLEAR temp172.
    DATA temp35 LIKE LINE OF temp172.
    temp35 = |{ lv_table - 1 }|.
    INSERT temp35 INTO TABLE temp172.
    mo_test->event( val   = `SELECT`
                    t_arg = temp172 ).
    ls_before = element( lv_table ).
    " a column is dragged to its place
    DATA temp174 TYPE string_table.
    CLEAR temp174.
    INSERT `0` INTO TABLE temp174.
    INSERT `2` INTO TABLE temp174.
    INSERT `After` INTO TABLE temp174.
    mo_test->event( val   = `COLUMN_MOVE`
                    t_arg = temp174 ).
    ls_after = element( lv_table ).
    FIELD-SYMBOLS <temp176> LIKE LINE OF ls_before-t_column.
    DATA temp177 LIKE sy-tabix.
    temp177 = sy-tabix.
    READ TABLE ls_before-t_column INDEX 2 ASSIGNING <temp176>.
    sy-tabix = temp177.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp36> LIKE LINE OF ls_after-t_column.
    DATA temp37 LIKE sy-tabix.
    temp37 = sy-tabix.
    READ TABLE ls_after-t_column INDEX 1 ASSIGNING <temp36>.
    sy-tabix = temp37.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp176> act = <temp36> ).
    FIELD-SYMBOLS <temp178> LIKE LINE OF ls_before-t_column.
    DATA temp179 LIKE sy-tabix.
    temp179 = sy-tabix.
    READ TABLE ls_before-t_column INDEX 1 ASSIGNING <temp178>.
    sy-tabix = temp179.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp38> LIKE LINE OF ls_after-t_column.
    DATA temp39 LIKE sy-tabix.
    temp39 = sy-tabix.
    READ TABLE ls_after-t_column INDEX 3 ASSIGNING <temp38>.
    sy-tabix = temp39.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp178> act = <temp38> ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_column ) act = lines( ls_after-t_column ) ).

    " its barcode is a dialog on that row of the columns
    DATA temp180 TYPE string_table.
    CLEAR temp180.
    INSERT `1` INTO TABLE temp180.
    mo_test->event( val   = `COLUMN_MORE`
                    t_arg = temp180 ).
    DATA temp41 TYPE xsdboolean.
    temp41 = boolc( mo_test->popup_xml( ) CS `/MT_COLUMN/1/SYMBOLOGY` ).
    cl_abap_unit_assert=>assert_true( temp41 ).
    mo_test->set_model( path = `/MT_COLUMN/1/SYMBOLOGY`
                        val  = zabapdoc_cl_adoc_pdf_barcode=>cs_type-qr ).
    mo_test->set_model( path = `/MT_COLUMN/1/HEIGHT`
                        val  = `12` ).
    mo_test->event( `COLUMN_OK` ).
    ls_after = element( lv_table ).
    FIELD-SYMBOLS <temp182> LIKE LINE OF ls_after-t_column.
    DATA temp183 LIKE sy-tabix.
    temp183 = sy-tabix.
    READ TABLE ls_after-t_column INDEX 2 ASSIGNING <temp182>.
    sy-tabix = temp183.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabapdoc_cl_adoc_pdf_barcode=>cs_type-qr act = <temp182>-symbology ).
    FIELD-SYMBOLS <temp184> LIKE LINE OF ls_after-t_column.
    DATA temp185 LIKE sy-tabix.
    temp185 = sy-tabix.
    READ TABLE ls_after-t_column INDEX 2 ASSIGNING <temp184>.
    sy-tabix = temp185.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 12 act = <temp184>-height ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD check_lists_what_is_wrong.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_text TYPE i.
    " the sample names only what its class has
    DATA temp186 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp186 ?= mo_test->app( ).
    lo_app = temp186.
    cl_abap_unit_assert=>assert_initial( lo_app->mt_problem ).
    cl_abap_unit_assert=>assert_equals( exp = `Check` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).

    " a placeholder the class does not have, and an element that is hidden
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp187 TYPE string_table.
    CLEAR temp187.
    DATA temp40 LIKE LINE OF temp187.
    temp40 = |{ lv_text - 1 }|.
    INSERT temp40 INTO TABLE temp187.
    mo_test->event( val   = `SELECT`
                    t_arg = temp187 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Route {ROUTE}` ).
    mo_test->event( `APPLY` ).
    DATA temp189 TYPE string_table.
    CLEAR temp189.
    INSERT `0` INTO TABLE temp189.
    mo_test->event( val   = `HIDE`
                    t_arg = temp189 ).
    cl_abap_unit_assert=>assert_equals( exp = `Check (2)` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
    DATA temp191 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp191 ?= mo_test->app( ).
    lo_app = temp191.
    FIELD-SYMBOLS <temp192> LIKE LINE OF lo_app->mt_problem.
    DATA temp193 LIKE sy-tabix.
    temp193 = sy-tabix.
    READ TABLE lo_app->mt_problem INDEX 1 ASSIGNING <temp192>.
    sy-tabix = temp193.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp42 TYPE xsdboolean.
    temp42 = boolc( <temp192>-text CS `ROUTE` ).
    cl_abap_unit_assert=>assert_true( temp42 ).
    FIELD-SYMBOLS <temp194> LIKE LINE OF lo_app->mt_problem.
    DATA temp195 LIKE sy-tabix.
    temp195 = sy-tabix.
    READ TABLE lo_app->mt_problem INDEX 1 ASSIGNING <temp194>.
    sy-tabix = temp195.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = lv_text act = <temp194>-element ).

    " the list, and from a row of it to the element
    mo_test->event( `CHECK` ).
    DATA temp43 TYPE xsdboolean.
    temp43 = boolc( mo_test->popup_xml( ) CS `CHECK_GO` ).
    cl_abap_unit_assert=>assert_true( temp43 ).
    DATA temp196 TYPE string_table.
    CLEAR temp196.
    INSERT `1` INTO TABLE temp196.
    mo_test->event( val   = `CHECK_GO`
                    t_arg = temp196 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/0/SELECTED` ) ).
    DATA temp198 TYPE string_table.
    CLEAR temp198.
    INSERT `0` INTO TABLE temp198.
    mo_test->event( val   = `CHECK_GO`
                    t_arg = temp198 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/SELECTED| ) ).
  ENDMETHOD.

  METHOD class_as_a_file.
    DATA lv_response TYPE string.
    DATA lv_file TYPE string.
    " Export hands the class over as a file
    mo_test->event( `CODE` ).
    DATA temp44 TYPE xsdboolean.
    temp44 = boolc( mo_test->popup_xml( ) CS `CODE_DOWNLOAD` ).
    cl_abap_unit_assert=>assert_true( temp44 ).
    mo_test->event( `CODE_DOWNLOAD` ).
    lv_response = mo_test->response( ).
    DATA temp45 TYPE xsdboolean.
    temp45 = boolc( lv_response CS `DOWNLOAD_B64_FILE` ).
    cl_abap_unit_assert=>assert_true( temp45 ).
    DATA temp46 TYPE xsdboolean.
    temp46 = boolc( lv_response CS `zcl_delivery_note.clas.abap` ).
    cl_abap_unit_assert=>assert_true( temp46 ).
    DATA temp47 TYPE xsdboolean.
    temp47 = boolc( lv_response CS `data:text/plain;base64,` ).
    cl_abap_unit_assert=>assert_true( temp47 ).

    " and Import reads a file as it reads what is pasted
    mo_test->event( `PASTE` ).
    DATA temp48 TYPE xsdboolean.
    temp48 = boolc( mo_test->popup_xml( ) CS `PASTE_FILE` ).
    cl_abap_unit_assert=>assert_true( temp48 ).
    lv_file = `data:text/plain;base64,` && zabapdoc_cl_adoc_pdf_context=>conv_encode_x_base64(
                                               zabapdoc_cl_adoc_pdf_context=>conv_get_xstring_by_string( a_class( ) ) ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = lv_file ).
    mo_test->event( `PASTE_FILE` ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = form( )-format ).
    DATA temp49 TYPE xsdboolean.
    temp49 = boolc( mo_test->model( `/MV_TITLE` ) CS `zcl_not_here` ).
    cl_abap_unit_assert=>assert_true( temp49 ).
  ENDMETHOD.

  METHOD rows_of_a_sample_table.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before TYPE string.
    DATA lv_row TYPE i.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    " the dialog lists the table of the class with the rows it has
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp200 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp200 ?= mo_test->app( ).
    lo_app = temp200.
    DATA temp201 LIKE sy-subrc.
    READ TABLE lo_app->mt_sample WITH KEY path = `T_ITEMS` TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      temp201 = sy-tabix.
    ELSE.
      temp201 = 0.
    ENDIF.
    lv_row = temp201.
    DATA temp50 TYPE xsdboolean.
    temp50 = boolc( lv_row > 0 ).
    cl_abap_unit_assert=>assert_true( temp50 ).
    FIELD-SYMBOLS <temp202> LIKE LINE OF lo_app->mt_sample.
    DATA temp203 LIKE sy-tabix.
    temp203 = sy-tabix.
    READ TABLE lo_app->mt_sample INDEX lv_row ASSIGNING <temp202>.
    sy-tabix = temp203.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `3` act = <temp202>-value ).

    " sixty rows are more than a page: the printout is a longer one
    mo_test->set_model( path = |/MT_SAMPLE/{ lv_row - 1 }/VALUE|
                        val  = `60` ).
    mo_test->event( `SAMPLE_APPLY` ).
    DATA temp51 TYPE xsdboolean.
    temp51 = boolc( strlen( mo_test->model( `/MV_PREVIEW` ) ) > strlen( lv_before ) + 2000 ).
    cl_abap_unit_assert=>assert_true( temp51 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp204 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp204 ?= mo_test->app( ).
    lo_app = temp204.
    FIELD-SYMBOLS <temp205> LIKE LINE OF lo_app->mt_sample.
    DATA temp206 LIKE sy-tabix.
    temp206 = sy-tabix.
    READ TABLE lo_app->mt_sample INDEX lv_row ASSIGNING <temp205>.
    sy-tabix = temp206.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `60` act = <temp205>-value ).
    " and none at all is a table without rows
    mo_test->set_model( path = |/MT_SAMPLE/{ lv_row - 1 }/VALUE|
                        val  = `0` ).
    mo_test->event( `SAMPLE_APPLY` ).
    DATA temp52 TYPE xsdboolean.
    temp52 = boolc( strlen( mo_test->model( `/MV_PREVIEW` ) ) < strlen( lv_before ) ).
    cl_abap_unit_assert=>assert_true( temp52 ).
    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->event( `SAMPLE_RESET` ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD changed_form_is_asked_for.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a form with changes is not replaced without a word
    mo_test->event( `ADD_TEXT` ).
    ls_form = form( ).
    mo_test->event( `NEW` ).
    DATA temp53 TYPE xsdboolean.
    temp53 = boolc( mo_test->popup_xml( ) CS `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_true( temp53 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = form( )-t_element ).
    mo_test->event( `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).

    " nor by a sample - and a form without changes is
    mo_test->event( `UNDO` ).
    mo_test->event( `SAMPLES` ).
    DATA temp207 TYPE string_table.
    CLEAR temp207.
    INSERT `2` INTO TABLE temp207.
    mo_test->event( val   = `SAMPLE_PICK`
                    t_arg = temp207 ).
    mo_test->event( `SAMPLE_OPEN` ).
    DATA temp54 TYPE xsdboolean.
    temp54 = boolc( mo_test->popup_xml( ) CS `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_true( temp54 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = form( )-t_element ).
    mo_test->event( `CONFIRM_OK` ).
    DATA temp55 TYPE xsdboolean.
    temp55 = boolc( ls_form-t_element = form( )-t_element ).
    cl_abap_unit_assert=>assert_false( temp55 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    ls_form = form( ).
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).
  ENDMETHOD.

  METHOD look_for_the_ticked.
    DATA lv_first TYPE i.
    DATA lv_other TYPE i.
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    " two texts and the table
    ls_form = form( ).
    LOOP AT ls_form-t_element ASSIGNING <element> WHERE type = zabapdoc_cl_adoc_pdf_form=>cs_type-text.
      IF lv_first = 0.
        lv_first = sy-tabix.
        CONTINUE.
      ENDIF.
      lv_other = sy-tabix.
      EXIT.
    ENDLOOP.
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    DATA temp209 TYPE string_table.
    CLEAR temp209.
    DATA temp41 LIKE LINE OF temp209.
    temp41 = |{ lv_first - 1 }|.
    INSERT temp41 INTO TABLE temp209.
    mo_test->event( val   = `SELECT`
                    t_arg = temp209 ).
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `CC0000` ).
    mo_test->set_model( path = `/MS_EDIT/SIZE`
                        val  = 14 ).
    mo_test->set_model( path = `/MS_EDIT/ALIGN`
                        val  = `R` ).
    mo_test->set_model( path = `/MS_EDIT/BOLD`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).

    " the look of the selected element for the ticked ones
    mo_test->set_model( path = `/MV_MULTI`
                        val  = abap_true ).
    mo_test->event( `MULTI` ).
    DATA temp56 TYPE xsdboolean.
    temp56 = boolc( mo_test->view_xml( ) CS `MULTI_LOOK` ).
    cl_abap_unit_assert=>assert_true( temp56 ).
    mo_test->set_model( path = |/MT_LIST/{ lv_other - 1 }/MARK|
                        val  = abap_true ).
    mo_test->set_model( path = |/MT_LIST/{ lv_table - 1 }/MARK|
                        val  = abap_true ).
    mo_test->event( `MULTI_LOOK` ).
    cl_abap_unit_assert=>assert_equals( exp = `CC0000` act = element( lv_other )-color ).
    cl_abap_unit_assert=>assert_equals( exp = element( lv_first )-font act = element( lv_other )-font ).
    cl_abap_unit_assert=>assert_equals( exp = 14 act = element( lv_other )-size ).
    cl_abap_unit_assert=>assert_equals( exp = `R` act = element( lv_other )-align ).
    " a table takes the font and the colour, not the alignment of a text
    cl_abap_unit_assert=>assert_equals( exp = `CC0000` act = element( lv_table )-color ).
    cl_abap_unit_assert=>assert_equals( exp = 14 act = element( lv_table )-size ).
    cl_abap_unit_assert=>assert_differs( exp = `R` act = element( lv_table )-align ).
    " what it says stays its own
    FIELD-SYMBOLS <temp211> LIKE LINE OF ls_form-t_element.
    DATA temp212 LIKE sy-tabix.
    temp212 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_other ASSIGNING <temp211>.
    sy-tabix = temp212.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp211>-text act = element( lv_other )-text ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD outside_the_page.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    " a box is always at its place: beyond the right edge of an A4 page
    mo_test->event( `ADD_RECT` ).
    DATA temp213 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp213 ?= mo_test->app( ).
    lo_app = temp213.
    cl_abap_unit_assert=>assert_initial( lo_app->mt_problem ).
    mo_test->set_model( path = `/MS_EDIT/X`
                        val  = 180 ).
    mo_test->event( `APPLY` ).
    DATA temp214 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp214 ?= mo_test->app( ).
    lo_app = temp214.
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lo_app->mt_problem ) ).
    FIELD-SYMBOLS <temp215> LIKE LINE OF lo_app->mt_problem.
    DATA temp216 LIKE sy-tabix.
    temp216 = sy-tabix.
    READ TABLE lo_app->mt_problem INDEX 1 ASSIGNING <temp215>.
    sy-tabix = temp216.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp57 TYPE xsdboolean.
    temp57 = boolc( <temp215>-text CS `outside the page` ).
    cl_abap_unit_assert=>assert_true( temp57 ).
    cl_abap_unit_assert=>assert_equals( exp = `Check (1)` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
    " on a page that is wide enough it is no finding
    mo_test->set_model( path = `/MS_HEAD/ORIENTATION`
                        val  = `L` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Check` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
  ENDMETHOD.

  METHOD help_and_used_colours.
    DATA lv_text TYPE i.
    " every group of the properties says what it is for
    DATA temp58 TYPE xsdboolean.
    temp58 = boolc( mo_test->view_xml( ) CS `id="help_place"` ).
    cl_abap_unit_assert=>assert_true( temp58 ).
    DATA temp217 TYPE string_table.
    CLEAR temp217.
    INSERT `PLACE` INTO TABLE temp217.
    mo_test->event( val   = `HELP`
                    t_arg = temp217 ).
    DATA temp59 TYPE xsdboolean.
    temp59 = boolc( mo_test->popover_xml( ) CS `millimetres` ).
    cl_abap_unit_assert=>assert_true( temp59 ).

    " the palette offers the colours the form has, once there are two
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp219 TYPE string_table.
    CLEAR temp219.
    DATA temp42 LIKE LINE OF temp219.
    temp42 = |{ lv_text - 1 }|.
    INSERT temp42 INTO TABLE temp219.
    mo_test->event( val   = `SELECT`
                    t_arg = temp219 ).
    DATA temp221 TYPE string_table.
    CLEAR temp221.
    INSERT `COLOR` INTO TABLE temp221.
    INSERT `#123456` INTO TABLE temp221.
    mo_test->event( val   = `COLOR_SET`
                    t_arg = temp221 ).
    DATA temp223 TYPE string_table.
    CLEAR temp223.
    INSERT `COLOR` INTO TABLE temp223.
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = temp223 ).
    DATA temp60 TYPE xsdboolean.
    temp60 = boolc( mo_test->popover_xml( ) CS `In this form` ).
    cl_abap_unit_assert=>assert_true( temp60 ).
    DATA temp61 TYPE xsdboolean.
    temp61 = boolc( mo_test->popover_xml( ) CS `#123456` ).
    cl_abap_unit_assert=>assert_true( temp61 ).
    " a new form has none to offer
    mo_test->event( `NEW` ).
    mo_test->event( `CONFIRM_OK` ).
    mo_test->event( `ADD_TEXT` ).
    DATA temp225 TYPE string_table.
    CLEAR temp225.
    INSERT `COLOR` INTO TABLE temp225.
    mo_test->event( val   = `COLOR_PICK`
                    t_arg = temp225 ).
    DATA temp62 TYPE xsdboolean.
    temp62 = boolc( mo_test->popover_xml( ) CS `In this form` ).
    cl_abap_unit_assert=>assert_false( temp62 ).
  ENDMETHOD.

  METHOD data_of_a_real_document.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before TYPE string.
    DATA lv_json TYPE string.
    DATA lv_row TYPE i.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp63 TYPE xsdboolean.
    temp63 = boolc( mo_test->popup_xml( ) CS `as JSON` ).
    cl_abap_unit_assert=>assert_true( temp63 ).

    " the data of a document: values, a structure, the rows of a table -
    " names in any case, a member the class does not have, an escaped quote
    lv_json = `{ "vbeln": "80004711", "NAME" : "Ada \"the first\" Lovelace",` && cl_abap_char_utilities=>newline &&
              `  "ADDRESS": { "CITY": "London", "unknown": [ 1, { "a": null } ] },` &&
              `  "T_ITEMS": [ { "POSNR": 10, "ARKTX": "Hexagon nut M8", "LFIMG": 12.5 },` &&
              `               { "POSNR": 20, "ARKTX": "Washer", "LFIMG": 100 } ], "extra": true }`.
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = lv_json ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).

    " the values of the printout are the document's
    DATA temp227 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp227 ?= mo_test->app( ).
    lo_app = temp227.
    FIELD-SYMBOLS <temp228> LIKE LINE OF lo_app->mt_value.
    DATA temp229 LIKE sy-tabix.
    temp229 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `VBELN` ASSIGNING <temp228>.
    sy-tabix = temp229.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `80004711` act = <temp228>-value ).
    FIELD-SYMBOLS <temp230> LIKE LINE OF lo_app->mt_value.
    DATA temp231 LIKE sy-tabix.
    temp231 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `NAME` ASSIGNING <temp230>.
    sy-tabix = temp231.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Ada "the first" Lovelace` act = <temp230>-value ).
    FIELD-SYMBOLS <temp232> LIKE LINE OF lo_app->mt_value.
    DATA temp233 LIKE sy-tabix.
    temp233 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `ADDRESS-CITY` ASSIGNING <temp232>.
    sy-tabix = temp233.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `London` act = <temp232>-value ).
    " and its table has the rows of the document
    mo_test->event( `SAMPLE_EDIT` ).
    DATA temp234 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp234 ?= mo_test->app( ).
    lo_app = temp234.
    DATA temp235 LIKE sy-subrc.
    READ TABLE lo_app->mt_sample WITH KEY path = `T_ITEMS` TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      temp235 = sy-tabix.
    ELSE.
      temp235 = 0.
    ENDIF.
    lv_row = temp235.
    FIELD-SYMBOLS <temp236> LIKE LINE OF lo_app->mt_sample.
    DATA temp237 LIKE sy-tabix.
    temp237 = sy-tabix.
    READ TABLE lo_app->mt_sample INDEX lv_row ASSIGNING <temp236>.
    sy-tabix = temp237.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `2` act = <temp236>-value ).
    cl_abap_unit_assert=>assert_equals( exp = lv_json act = mo_test->model( `/MV_SAMPLE_JSON` ) ).

    " a value typed in the dialog goes on top of it
    mo_test->set_model( path = `/MT_SAMPLE/0/VALUE`
                        val  = `90000001` ).
    mo_test->event( `SAMPLE_APPLY` ).
    DATA temp238 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp238 ?= mo_test->app( ).
    lo_app = temp238.
    FIELD-SYMBOLS <temp239> LIKE LINE OF lo_app->mt_value.
    DATA temp240 LIKE sy-tabix.
    temp240 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `VBELN` ASSIGNING <temp239>.
    sy-tabix = temp240.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `90000001` act = <temp239>-value ).
    FIELD-SYMBOLS <temp241> LIKE LINE OF lo_app->mt_value.
    DATA temp242 LIKE sy-tabix.
    temp242 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `ADDRESS-CITY` ASSIGNING <temp241>.
    sy-tabix = temp242.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `London` act = <temp241>-value ).

    " what is no JSON stays in the dialog, and the printout as it is
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = `{ "VBELN": "1", "T_ITEMS": [ { "POSNR": 10 ` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = `VBELN = 1` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).

    " Reset takes all of it back
    mo_test->event( `SAMPLE_RESET` ).
    DATA temp243 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp243 ?= mo_test->app( ).
    lo_app = temp243.
    FIELD-SYMBOLS <temp244> LIKE LINE OF lo_app->mt_value.
    DATA temp245 LIKE sy-tabix.
    temp245 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `VBELN` ASSIGNING <temp244>.
    sy-tabix = temp245.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_differs( exp = `90000001` act = <temp244>-value ).
    FIELD-SYMBOLS <temp246> LIKE LINE OF lo_app->mt_value.
    DATA temp247 LIKE sy-tabix.
    temp247 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `ADDRESS-CITY` ASSIGNING <temp246>.
    sy-tabix = temp247.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_differs( exp = `London` act = <temp246>-value ).
  ENDMETHOD.

  METHOD json_behind_a_line_end.
    " what is copied out of a file may begin with a line end or a tab
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = |\n\t \{ "VBELN": "80004711" \}\n| ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    DATA temp248 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp248 ?= mo_test->app( ).
    lo_app = temp248.
    FIELD-SYMBOLS <temp249> LIKE LINE OF lo_app->mt_value.
    DATA temp250 LIKE sy-tabix.
    temp250 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `VBELN` ASSIGNING <temp249>.
    sy-tabix = temp250.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `80004711` act = <temp249>-value ).

    " an array is JSON, and still not the data of a class
    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = |\n[ \{ "VBELN": "1" \} ]| ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD name_too_long_to_declare.
    " an attribute has 30 characters at most: a longer name is unknown to
    " the class, and there is nothing to declare for it
    DATA lv_text TYPE i.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp251 TYPE string_table.
    CLEAR temp251.
    DATA temp43 LIKE LINE OF temp251.
    temp43 = |{ lv_text - 1 }|.
    INSERT temp43 INTO TABLE temp251.
    mo_test->event( val   = `SELECT`
                    t_arg = temp251 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = |\{{ repeat( val = `A` occ = 31 ) }\}| ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = |\{{ repeat( val = `A` occ = 30 ) }\}| ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/DECLARE` ) ).
  ENDMETHOD.

  METHOD unknown_names_all_listed.
    " a name that begins another one of the list is listed too
    DATA temp253 TYPE string_table.
    CLEAR temp253.
    INSERT `0` INTO TABLE temp253.
    mo_test->event( val   = `SELECT`
                    t_arg = temp253 ).
    mo_test->set_model( path = `/MS_EDIT/CONDITION`
                        val  = `NO_FIELD_OLD` ).
    mo_test->event( `APPLY` ).
    DATA temp255 TYPE string_table.
    CLEAR temp255.
    INSERT `1` INTO TABLE temp255.
    mo_test->event( val   = `SELECT`
                    t_arg = temp255 ).
    mo_test->set_model( path = `/MS_EDIT/CONDITION`
                        val  = `NO_FIELD` ).
    mo_test->event( `APPLY` ).
    mo_test->event( `CODE` ).
    DATA temp64 TYPE xsdboolean.
    temp64 = boolc( mo_test->model( `/MV_UNKNOWN_ALL` ) CS `: NO_FIELD_OLD NO_FIELD.` ).
    cl_abap_unit_assert=>assert_true( temp64 ).
  ENDMETHOD.

  METHOD canvas_keeps_column_title.
    " the canvas is given a title without the character that separates the
    " parts of its row: a drag of another element does not take it away
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp257 TYPE string_table.
    CLEAR temp257.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp257.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp257 ).
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    DATA temp259 TYPE string_table.
    CLEAR temp259.
    DATA temp44 LIKE LINE OF temp259.
    temp44 = |{ lv_table - 1 }|.
    INSERT temp44 INTO TABLE temp259.
    mo_test->event( val   = `SELECT`
                    t_arg = temp259 ).
    mo_test->set_model( path = `/MT_COLUMN/0/TITLE`
                        val  = `Pos|Item` ).
    mo_test->event( `APPLY` ).
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 40 ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp261> LIKE LINE OF ls_form-t_element.
    DATA temp262 LIKE sy-tabix.
    temp262 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp261>.
    sy-tabix = temp262.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 40 act = <temp261>-x ).
    FIELD-SYMBOLS <temp263> LIKE LINE OF ls_form-t_element.
    DATA temp264 LIKE sy-tabix.
    temp264 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_table ASSIGNING <temp263>.
    sy-tabix = temp264.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp45> LIKE LINE OF <temp263>-t_column.
    DATA temp46 LIKE sy-tabix.
    temp46 = sy-tabix.
    READ TABLE <temp263>-t_column INDEX 1 ASSIGNING <temp45>.
    sy-tabix = temp46.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Pos|Item` act = <temp45>-title ).
  ENDMETHOD.

  METHOD delete_key_in_the_list.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lv_view TYPE string.
    " the key is the list's: a control listens for it there, and only there
    lv_view = mo_test->view_xml( ).
    DATA temp65 TYPE xsdboolean.
    temp65 = boolc( lv_view CS `KeyPress` ).
    cl_abap_unit_assert=>assert_true( temp65 ).
    DATA temp66 TYPE xsdboolean.
    temp66 = boolc( lv_view CS `within="elements"` ).
    cl_abap_unit_assert=>assert_true( temp66 ).
    DATA temp67 TYPE xsdboolean.
    temp67 = boolc( lv_view CS `id="elements"` ).
    cl_abap_unit_assert=>assert_true( temp67 ).

    " it deletes the selected element
    ls_before = form( ).
    DATA temp265 TYPE string_table.
    CLEAR temp265.
    INSERT `2` INTO TABLE temp265.
    mo_test->event( val   = `SELECT`
                    t_arg = temp265 ).
    mo_test->event( `DELETE_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 1 act = lines( form( )-t_element ) ).
    FIELD-SYMBOLS <temp267> LIKE LINE OF ls_before-t_element.
    DATA temp268 LIKE sy-tabix.
    temp268 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 4 ASSIGNING <temp267>.
    sy-tabix = temp268.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp267> act = element( 3 ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_LIST/2/SELECTED` ) ).
    mo_test->event( `UNDO` ).

    " and with several rows ticked, those
    mo_test->set_model( path = `/MV_MULTI`
                        val  = abap_true ).
    mo_test->event( `MULTI` ).
    mo_test->set_model( path = `/MT_LIST/0/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/1/MARK`
                        val  = abap_true ).
    mo_test->event( `DELETE_KEY` ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_before-t_element ) - 2 act = lines( form( )-t_element ) ).
    FIELD-SYMBOLS <temp269> LIKE LINE OF ls_before-t_element.
    DATA temp270 LIKE sy-tabix.
    temp270 = sy-tabix.
    READ TABLE ls_before-t_element INDEX 3 ASSIGNING <temp269>.
    sy-tabix = temp270.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp269> act = element( 1 ) ).
  ENDMETHOD.

  METHOD nothing_selected.
    " a form without an element says what to do, and has nothing to move
    mo_test->event( `NEW` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/EMPTY` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/ELEMENT` ) ).
    mo_test->event( `DUPLICATE_KEY` ).
    mo_test->event( `DELETE` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).
    mo_test->event( `ADD_TEXT` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/EMPTY` ) ).
  ENDMETHOD.

  METHOD column_barcode.
    DATA lt_arg     TYPE string_table.
    DATA lv_table   TYPE i.
    DATA lv_columns TYPE string.
    DATA ls_form    TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_element TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    DATA ls_column  TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_column.

    INSERT `DELIVERY_CANVAS` INTO TABLE lt_arg.
    mo_test->event( val   = `SAMPLE`
                    t_arg = lt_arg ).
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    CLEAR lt_arg.
    DATA temp271 LIKE LINE OF lt_arg.
    temp271 = |{ lv_table - 1 }|.
    INSERT temp271 INTO TABLE lt_arg.
    mo_test->event( val   = `SELECT`
                    t_arg = lt_arg ).
    DATA temp68 TYPE xsdboolean.
    temp68 = boolc( mo_test->view_xml( ) CS `{SYMBOLOGY}` ).
    cl_abap_unit_assert=>assert_true( temp68 ).

    " the first column becomes a QR code of 12 mm
    mo_test->set_model( path = `/MT_COLUMN/0/SYMBOLOGY`
                        val  = `QR` ).
    mo_test->set_model( path = `/MT_COLUMN/0/HEIGHT`
                        val  = `12` ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    READ TABLE ls_form-t_element INDEX lv_table INTO ls_element.
    READ TABLE ls_element-t_column INDEX 1 INTO ls_column.
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = ls_column-symbology ).
    cl_abap_unit_assert=>assert_equals( exp = `12.00` act = |{ ls_column-height }| ).

    " the canvas does not carry it: a row coming back keeps it
    lv_columns = mo_test->model( |/MT_DESIGN/{ lv_table - 1 }/COLUMNS| ).
    cl_abap_unit_assert=>assert_char_cp( exp = `*|*|*|*` act = lv_columns ).
    mo_test->set_model( path = |/MT_DESIGN/{ lv_table - 1 }/COLUMNS|
                        val  = lv_columns ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    READ TABLE ls_form-t_element INDEX lv_table INTO ls_element.
    READ TABLE ls_element-t_column INDEX 1 INTO ls_column.
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = ls_column-symbology ).
    cl_abap_unit_assert=>assert_equals( exp = `12.00` act = |{ ls_column-height }| ).
  ENDMETHOD.

  METHOD starts_with_the_sample.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lv_definition TYPE string.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    DATA lv_view TYPE string.
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_form-t_element ) ).
    " the form is the one the demo class returns, and the class is named
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_DELIVERY_NOTE` act = ls_form-data_class ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_delivery_note` act = mo_test->model( `/MV_TITLE` ) ).
    " the class of the form is on screen as source, in the first tab
    DATA temp272 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp272 ?= mo_test->app( ).
    lv_definition = temp272->mv_definition.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_definition
                                                    sub = `CLASS zcl_delivery_note DEFINITION` ) ).
    DATA temp273 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp273 TYPE /z2ui5/cl_pdf_editor.
    lo_fresh = /z2ui5/cl_ui5_test=>start( temp273 ).
    cl_abap_unit_assert=>assert_equals( exp = `CLASS` act = lo_fresh->model( `/MV_TAB` ) ).
    DATA temp69 TYPE xsdboolean.
    temp69 = boolc( lo_fresh->view_xml( ) CS `<code:CodeEditor` ).
    cl_abap_unit_assert=>assert_true( temp69 ).
    DATA temp70 TYPE xsdboolean.
    temp70 = boolc( lo_fresh->view_xml( ) CS `ADD_BARCODE` ).
    cl_abap_unit_assert=>assert_false( temp70 ).

    " three panes: the elements, the properties, the printout
    lv_view = mo_test->view_xml( ).
    DATA temp71 TYPE xsdboolean.
    temp71 = boolc( lv_view CS `<l:Splitter` ).
    cl_abap_unit_assert=>assert_true( temp71 ).
    DATA temp72 TYPE xsdboolean.
    temp72 = boolc( lv_view CS `ADD_TABLE` ).
    cl_abap_unit_assert=>assert_true( temp72 ).
    DATA temp73 TYPE xsdboolean.
    temp73 = boolc( lv_view CS `<SegmentedButton` ).
    cl_abap_unit_assert=>assert_true( temp73 ).
    " the samples to start from - the menu Add has items of its own
    DATA temp74 TYPE xsdboolean.
    temp74 = boolc( lv_view CS `'SAMPLES'` ).
    cl_abap_unit_assert=>assert_true( temp74 ).
    DATA temp75 TYPE xsdboolean.
    temp75 = boolc( lv_view CS `<core:HTML` ).
    cl_abap_unit_assert=>assert_true( temp75 ).


    " the first element is selected and its properties are on screen
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = mo_test->model( `/MS_EDIT/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/0/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/1/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = mo_test->model( `/MT_LIST/0/TITLE` ) ).
  ENDMETHOD.

  METHOD preview_is_a_pdf.
    " an iframe with the file as a data URI: %PDF-1.4 in base64 starts with
    " JVBERi0x
    DATA lv_preview TYPE string.
    lv_preview = mo_test->model( `/MV_PREVIEW` ).
    DATA temp76 TYPE xsdboolean.
    temp76 = boolc( lv_preview CS `<iframe ` ).
    cl_abap_unit_assert=>assert_true( temp76 ).
    DATA temp77 TYPE xsdboolean.
    temp77 = boolc( lv_preview CS `src="data:application/pdf;base64,JVBERi0x` ).
    cl_abap_unit_assert=>assert_true( temp77 ).
    DATA temp78 TYPE xsdboolean.
    temp78 = boolc( strlen( lv_preview ) > 1000 ).
    cl_abap_unit_assert=>assert_true( temp78 ).
  ENDMETHOD.

  METHOD select_shows_properties.
    " the position in the list counts from 0: the second element is the address
    DATA temp274 TYPE string_table.
    CLEAR temp274.
    INSERT `1` INTO TABLE temp274.
    mo_test->event( val   = `SELECT`
                    t_arg = temp274 ).
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = mo_test->model( `/MS_EDIT/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = |\{NAME\}\n\{ADDRESS-STREET\}\n\{ADDRESS-POSTCODE\} \{ADDRESS-CITY\}|
                                        act = mo_test->model( `/MS_EDIT/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/1/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/0/HIGHLIGHT` ) ).
    " a fixed text has a font, a position and a width, but no fill colour
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/FONT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/POSITION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/WIDTH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/FILL` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TABLE` ) ).
  ENDMETHOD.

  METHOD edit_changes_the_element.
    DATA lv_before TYPE string.
    DATA lv_index TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    lv_index = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp276 TYPE string_table.
    CLEAR temp276.
    DATA temp47 LIKE LINE OF temp276.
    temp47 = |{ lv_index - 1 }|.
    INSERT temp47 INTO TABLE temp276.
    mo_test->event( val   = `SELECT`
                    t_arg = temp276 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Changed text` ).
    mo_test->set_model( path = `/MS_EDIT/SIZE`
                        val  = 14 ).
    mo_test->event( `APPLY` ).

    ls_form = form( ).
    FIELD-SYMBOLS <temp278> LIKE LINE OF ls_form-t_element.
    DATA temp279 LIKE sy-tabix.
    temp279 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp278>.
    sy-tabix = temp279.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Changed text` act = <temp278>-text ).
    FIELD-SYMBOLS <temp280> LIKE LINE OF ls_form-t_element.
    DATA temp281 LIKE sy-tabix.
    temp281 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp280>.
    sy-tabix = temp281.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 14 act = <temp280>-size ).
    " the list shows the new text and the printout is another one
    cl_abap_unit_assert=>assert_equals( exp = `Changed text (fixed)`
                                        act = mo_test->model( |/MT_LIST/{ lv_index - 1 }/INFO| ) ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD edit_survives_a_selection.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " no APPLY in between: what was typed goes into the element it was
    " typed for when another one is selected
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Renamed` ).
    DATA temp282 TYPE string_table.
    CLEAR temp282.
    INSERT `3` INTO TABLE temp282.
    mo_test->event( val   = `SELECT`
                    t_arg = temp282 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp284> LIKE LINE OF ls_form-t_element.
    DATA temp285 LIKE sy-tabix.
    temp285 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp284>.
    sy-tabix = temp285.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Renamed` act = <temp284>-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Below the address` act = mo_test->model( `/MS_EDIT/NAME` ) ).
  ENDMETHOD.

  METHOD add_behind_the_selection.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp286 TYPE string_table.
    CLEAR temp286.
    INSERT `1` INTO TABLE temp286.
    mo_test->event( val   = `SELECT`
                    t_arg = temp286 ).
    mo_test->event( `ADD_TEXT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 12 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp288> LIKE LINE OF ls_form-t_element.
    DATA temp289 LIKE sy-tabix.
    temp289 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp288>.
    sy-tabix = temp289.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Text` act = <temp288>-text ).
    FIELD-SYMBOLS <temp290> LIKE LINE OF ls_form-t_element.
    DATA temp291 LIKE sy-tabix.
    temp291 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp290>.
    sy-tabix = temp291.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp290>-name ).
    " and the new element is the selected one
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/2/HIGHLIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Text` act = mo_test->model( `/MS_EDIT/TEXT` ) ).

    " with the last element selected it goes to the end
    DATA temp292 TYPE string_table.
    CLEAR temp292.
    INSERT `11` INTO TABLE temp292.
    mo_test->event( val   = `SELECT`
                    t_arg = temp292 ).
    mo_test->event( `ADD_SPACE` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp294> LIKE LINE OF ls_form-t_element.
    DATA temp295 LIKE sy-tabix.
    temp295 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 13 ASSIGNING <temp294>.
    sy-tabix = temp295.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabapdoc_cl_adoc_pdf_form=>cs_type-spacer act = <temp294>-type ).
  ENDMETHOD.

  METHOD add_every_type.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( `ADD_TABLE` ).
    mo_test->event( `ADD_LINE` ).
    mo_test->event( `ADD_RECT` ).
    mo_test->event( `ADD_SPACE` ).
    mo_test->event( `ADD_PAGE_BREAK` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 6 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp296> LIKE LINE OF ls_form-t_element.
    DATA temp297 LIKE sy-tabix.
    temp297 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp296>.
    sy-tabix = temp297.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `TEXT` act = <temp296>-type ).
    FIELD-SYMBOLS <temp298> LIKE LINE OF ls_form-t_element.
    DATA temp299 LIKE sy-tabix.
    temp299 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp298>.
    sy-tabix = temp299.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `TABLE` act = <temp298>-type ).
    FIELD-SYMBOLS <temp300> LIKE LINE OF ls_form-t_element.
    DATA temp301 LIKE sy-tabix.
    temp301 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp300>.
    sy-tabix = temp301.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 2 act = lines( <temp300>-t_column ) ).
    FIELD-SYMBOLS <temp302> LIKE LINE OF ls_form-t_element.
    DATA temp303 LIKE sy-tabix.
    temp303 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp302>.
    sy-tabix = temp303.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `LINE` act = <temp302>-type ).
    FIELD-SYMBOLS <temp304> LIKE LINE OF ls_form-t_element.
    DATA temp305 LIKE sy-tabix.
    temp305 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp304>.
    sy-tabix = temp305.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `RECT` act = <temp304>-type ).
    FIELD-SYMBOLS <temp306> LIKE LINE OF ls_form-t_element.
    DATA temp307 LIKE sy-tabix.
    temp307 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp306>.
    sy-tabix = temp307.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp306>-fixed ).
    FIELD-SYMBOLS <temp308> LIKE LINE OF ls_form-t_element.
    DATA temp309 LIKE sy-tabix.
    temp309 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 5 ASSIGNING <temp308>.
    sy-tabix = temp309.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `SPACE` act = <temp308>-type ).
    FIELD-SYMBOLS <temp310> LIKE LINE OF ls_form-t_element.
    DATA temp311 LIKE sy-tabix.
    temp311 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 6 ASSIGNING <temp310>.
    sy-tabix = temp311.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `PAGE_BREAK` act = <temp310>-type ).
    " a page break has nothing to set but its name
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/ELEMENT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/HEIGHT` ) ).
    " and the form still prints
    DATA temp79 TYPE xsdboolean.
    temp79 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp79 ).
  ENDMETHOD.

  METHOD delete_selected.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp312 TYPE string_table.
    CLEAR temp312.
    INSERT `10` INTO TABLE temp312.
    mo_test->event( val   = `SELECT`
                    t_arg = temp312 ).
    mo_test->event( `DELETE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 10 act = lines( ls_form-t_element ) ).
    " the last one was deleted: the one before it is selected now
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/9/HIGHLIGHT` ) ).

    DO 10 TIMES.
      mo_test->event( `DELETE` ).
    ENDDO.
    ls_form = form( ).
    cl_abap_unit_assert=>assert_initial( ls_form-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/ELEMENT` ) ).
    " nothing left to delete
    mo_test->event( `DELETE` ).
    cl_abap_unit_assert=>assert_initial( form( )-t_element ).
  ENDMETHOD.

  METHOD move_up_and_down.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp314 TYPE string_table.
    CLEAR temp314.
    INSERT `1` INTO TABLE temp314.
    mo_test->event( val   = `SELECT`
                    t_arg = temp314 ).
    mo_test->event( `UP` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp316> LIKE LINE OF ls_form-t_element.
    DATA temp317 LIKE sy-tabix.
    temp317 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp316>.
    sy-tabix = temp317.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp316>-name ).
    FIELD-SYMBOLS <temp318> LIKE LINE OF ls_form-t_element.
    DATA temp319 LIKE sy-tabix.
    temp319 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp318>.
    sy-tabix = temp319.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = <temp318>-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/0/HIGHLIGHT` ) ).
    " it is the first one now: up does nothing
    mo_test->event( `UP` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp320> LIKE LINE OF ls_form-t_element.
    DATA temp321 LIKE sy-tabix.
    temp321 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp320>.
    sy-tabix = temp321.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp320>-name ).

    mo_test->event( `DOWN` ).
    mo_test->event( `DOWN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp322> LIKE LINE OF ls_form-t_element.
    DATA temp323 LIKE sy-tabix.
    temp323 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp322>.
    sy-tabix = temp323.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp322>-name ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_form-t_element ) ).
  ENDMETHOD.

  METHOD columns_of_a_table.
    DATA lv_index TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    lv_index = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    DATA temp324 TYPE string_table.
    CLEAR temp324.
    DATA temp48 LIKE LINE OF temp324.
    temp48 = |{ lv_index - 1 }|.
    INSERT temp48 INTO TABLE temp324.
    mo_test->event( val   = `SELECT`
                    t_arg = temp324 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/TABLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = mo_test->model( `/MT_COLUMN/1/NAME` ) ).

    mo_test->event( `COLUMN_ADD` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp326> LIKE LINE OF ls_form-t_element.
    DATA temp327 LIKE sy-tabix.
    temp327 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp326>.
    sy-tabix = temp327.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 6 act = lines( <temp326>-t_column ) ).

    " the new column gets its component, the first one goes
    mo_test->set_model( path = `/MT_COLUMN/5/NAME`
                        val  = `EXTRA` ).
    DATA temp328 TYPE string_table.
    CLEAR temp328.
    INSERT `0` INTO TABLE temp328.
    mo_test->event( val   = `COLUMN_DELETE`
                    t_arg = temp328 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp330> LIKE LINE OF ls_form-t_element.
    DATA temp331 LIKE sy-tabix.
    temp331 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp330>.
    sy-tabix = temp331.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( <temp330>-t_column ) ).
    FIELD-SYMBOLS <temp332> LIKE LINE OF ls_form-t_element.
    DATA temp333 LIKE sy-tabix.
    temp333 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp332>.
    sy-tabix = temp333.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp49> LIKE LINE OF <temp332>-t_column.
    DATA temp50 LIKE sy-tabix.
    temp50 = sy-tabix.
    READ TABLE <temp332>-t_column INDEX 1 ASSIGNING <temp49>.
    sy-tabix = temp50.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = <temp49>-name ).
    FIELD-SYMBOLS <temp334> LIKE LINE OF ls_form-t_element.
    DATA temp335 LIKE sy-tabix.
    temp335 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_index ASSIGNING <temp334>.
    sy-tabix = temp335.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp51> LIKE LINE OF <temp334>-t_column.
    DATA temp52 LIKE sy-tabix.
    temp52 = sy-tabix.
    READ TABLE <temp334>-t_column INDEX 5 ASSIGNING <temp51>.
    sy-tabix = temp52.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `EXTRA` act = <temp51>-name ).
    cl_abap_unit_assert=>assert_equals( exp = `5 columns from T_ITEMS`
                                        act = mo_test->model( |/MT_LIST/{ lv_index - 1 }/INFO| ) ).
  ENDMETHOD.

  METHOD form_properties.
    DATA lv_before TYPE string.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->set_model( path = `/MS_HEAD/ORIENTATION`
                        val  = `L` ).
    mo_test->set_model( path = `/MS_HEAD/MARGIN_LEFT`
                        val  = 30 ).
    mo_test->set_model( path = `/MS_HEAD/FOOTER`
                        val  = `Footer` ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `L` act = ls_form-orientation ).
    cl_abap_unit_assert=>assert_equals( exp = 30 act = ls_form-margin_left ).
    cl_abap_unit_assert=>assert_equals( exp = `Footer` act = ls_form-footer ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
  ENDMETHOD.

  METHOD new_form_is_empty.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->event( `NEW` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_initial( ls_form-name ).
    cl_abap_unit_assert=>assert_initial( ls_form-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `A4` act = ls_form-format ).
    cl_abap_unit_assert=>assert_equals( exp = 20 act = ls_form-margin_top ).
    cl_abap_unit_assert=>assert_equals( exp = `[]` act = mo_test->model( `/MT_LIST` ) ).
    " an empty form is one empty page
    DATA temp80 TYPE xsdboolean.
    temp80 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp80 ).

    mo_test->event( `SAMPLE` ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( form( )-t_element ) ).
  ENDMETHOD.

  METHOD wrong_colour_keeps_pdf.
    " a colour that is none: the form does not print, the user is told and
    " the last printout stays
    DATA lv_before TYPE string.
    DATA lt_message TYPE /z2ui5/cl_ui5_test=>ty_t_message.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `red` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    lt_message = mo_test->messages( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_message ) ).
    FIELD-SYMBOLS <temp336> LIKE LINE OF lt_message.
    DATA temp337 LIKE sy-tabix.
    temp337 = sy-tabix.
    READ TABLE lt_message INDEX 1 ASSIGNING <temp336>.
    sy-tabix = temp337.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp81 TYPE xsdboolean.
    temp81 = boolc( <temp336>-text CS `red` ).
    cl_abap_unit_assert=>assert_true( temp81 ).

    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `FF0000` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD download_hands_over_pdf.
    DATA lt_action TYPE /z2ui5/cl_ui5_test=>ty_t_action.
    DATA lv_response TYPE string.
    mo_test->event( `DOWNLOAD` ).
    lt_action = mo_test->actions( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lt_action ) ).
    lv_response = mo_test->response( ).
    DATA temp82 TYPE xsdboolean.
    temp82 = boolc( lv_response CS `DOWNLOAD_B64_FILE` ).
    cl_abap_unit_assert=>assert_true( temp82 ).
    DATA temp83 TYPE xsdboolean.
    temp83 = boolc( lv_response CS `zcl_delivery_note.pdf` ).
    cl_abap_unit_assert=>assert_true( temp83 ).
  ENDMETHOD.

  METHOD field_index.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    FIELD-SYMBOLS <field> LIKE LINE OF lo_app->mt_field.
    DATA temp338 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp338 ?= mo_test->app( ).
    lo_app = temp338.
    LOOP AT lo_app->mt_field ASSIGNING <field>.
      IF <field>-path = path AND <field>-kind = kind.
        result = sy-tabix.
        RETURN.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD data_class_offers_fields.
    " the fields are what the definition declares: its public attributes,
    " a structure as a level of the path, a table with its columns
    DATA lv_view TYPE string.
    DATA temp84 TYPE xsdboolean.
    temp84 = boolc( field_index( path = `VBELN` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp84 ).
    DATA temp85 TYPE xsdboolean.
    temp85 = boolc( field_index( path = `ADDRESS-CITY` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp85 ).
    DATA temp86 TYPE xsdboolean.
    temp86 = boolc( field_index( path = `T_ITEMS` kind = `TABLE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp86 ).
    DATA temp87 TYPE xsdboolean.
    temp87 = boolc( field_index( path = `MATNR` kind = `COLUMN` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp87 ).
    " in the order they are declared; a value shows how a text names it
    " the left pane shows one of three: the class, the elements, the fields
    mo_test->set_model( path = `/MV_TAB`
                        val  = `FIELDS` ).
    mo_test->event( `TAB` ).
    lv_view = mo_test->view_xml( ).
    DATA temp88 TYPE xsdboolean.
    temp88 = boolc( lv_view CS `{PATH}` ).
    cl_abap_unit_assert=>assert_true( temp88 ).
    DATA temp89 TYPE xsdboolean.
    temp89 = boolc( lv_view CS `ADD_BARCODE` ).
    cl_abap_unit_assert=>assert_false( temp89 ).
    DATA temp90 TYPE xsdboolean.
    temp90 = boolc( lv_view CS `<code:CodeEditor` ).
    cl_abap_unit_assert=>assert_false( temp90 ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = mo_test->model( `/MT_FIELD/0/PATH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}` act = mo_test->model( `/MT_FIELD/0/INFO` ) ).
    mo_test->set_model( path = `/MV_TAB`
                        val  = `CLASS` ).
    mo_test->event( `TAB` ).
    DATA temp91 TYPE xsdboolean.
    temp91 = boolc( mo_test->view_xml( ) CS `<code:CodeEditor` ).
    cl_abap_unit_assert=>assert_true( temp91 ).
  ENDMETHOD.

  METHOD data_class_fills_preview.
    " the definition is the model: an attribute typed into it is a field
    " of the form at once, and the printout has a value for it
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_before LIKE lo_app->mv_preview.
    DATA lv_definition TYPE string.
    DATA lv_text TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp339 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp339 ?= mo_test->app( ).
    lo_app = temp339.
    lv_before = lo_app->mv_preview.
    lv_definition = replace( val  = lo_app->mv_definition
                                   sub  = |    DATA vbeln   TYPE string.\n|
                                   with = |    DATA vbeln   TYPE string.\n    DATA route   TYPE string.\n| ).
    cl_abap_unit_assert=>assert_differs( exp = lo_app->mv_definition act = lv_definition ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = lv_definition ).
    mo_test->event( `MODEL` ).
    DATA temp92 TYPE xsdboolean.
    temp92 = boolc( field_index( path = `ROUTE` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp92 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).

    " used in a text, it prints with its sample value: another file
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp340 TYPE string_table.
    CLEAR temp340.
    DATA temp53 LIKE LINE OF temp340.
    temp53 = |{ lv_text - 1 }|.
    INSERT temp53 INTO TABLE temp340.
    mo_test->event( val   = `SELECT`
                    t_arg = temp340 ).
    DATA temp342 TYPE string_table.
    CLEAR temp342.
    DATA temp54 LIKE LINE OF temp342.
    temp54 = |{ field_index( path = `ROUTE` kind = `VALUE` ) - 1 }|.
    INSERT temp54 INTO TABLE temp342.
    mo_test->event( val   = `FIELD`
                    t_arg = temp342 ).
    DATA temp344 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp344 ?= mo_test->app( ).
    lo_app = temp344.
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = lo_app->mv_preview ).
    ls_form = lo_app->form( ).
    FIELD-SYMBOLS <temp345> LIKE LINE OF ls_form-t_element.
    DATA temp346 LIKE sy-tabix.
    temp346 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_text ASSIGNING <temp345>.
    sy-tabix = temp346.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp93 TYPE xsdboolean.
    temp93 = boolc( <temp345>-text CS `{ROUTE}` ).
    cl_abap_unit_assert=>assert_true( temp93 ).

    " renamed in the source, the class has another name everywhere
    lv_definition = replace( val  = lv_definition
                             sub  = `zcl_delivery_note`
                             with = `zcl_renamed` ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = lv_definition ).
    mo_test->event( `MODEL` ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_renamed` act = mo_test->model( `/MV_TITLE` ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_RENAMED` act = ls_form-data_class ).
  ENDMETHOD.

  METHOD data_class_that_is_none.
    " a source somebody is in the middle of, and no source at all: no
    " complaint, the fields that can be read, and the form still prints -
    " with its placeholders where there is no class
    DATA lt_source TYPE string_table.
    DATA lv_source LIKE LINE OF lt_source.
    DATA temp347 TYPE string_table.
    CLEAR temp347.
    DATA temp55 LIKE LINE OF temp347.
    temp55 = |CLASS zcl_half DEFINITION.\n  PUBLIC SECTION.\n    DATA ok TYPE string.\n    DATA half TYPE |.
    INSERT temp55 INTO TABLE temp347.
    INSERT `this is no class` INTO TABLE temp347.
    INSERT `` INTO TABLE temp347.
    lt_source = temp347.
    LOOP AT lt_source INTO lv_source.
      mo_test->set_model( path = `/MV_DEFINITION`
                          val  = lv_source ).
      mo_test->event( `MODEL` ).
      cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
      DATA temp349 TYPE REF TO /z2ui5/cl_pdf_editor.
      temp349 ?= mo_test->app( ).
      DATA temp94 TYPE xsdboolean.
      temp94 = boolc( temp349->mv_preview CS `data:application/pdf;base64,` ).
      cl_abap_unit_assert=>assert_true(
          temp94 ).
    ENDLOOP.
    DATA temp350 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp350 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_initial( temp350->mt_field ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor` act = mo_test->model( `/MV_TITLE` ) ).
  ENDMETHOD.

  METHOD field_into_a_text.
    DATA lv_text TYPE i.
    DATA lv_field TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp351 TYPE string_table.
    CLEAR temp351.
    DATA temp56 LIKE LINE OF temp351.
    temp56 = |{ lv_text - 1 }|.
    INSERT temp56 INTO TABLE temp351.
    mo_test->event( val   = `SELECT`
                    t_arg = temp351 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `To: ` ).
    lv_field = field_index( path = `ADDRESS-CITY`
                                  kind = `VALUE` ).
    DATA temp353 TYPE string_table.
    CLEAR temp353.
    DATA temp57 LIKE LINE OF temp353.
    temp57 = |{ lv_field - 1 }|.
    INSERT temp57 INTO TABLE temp353.
    mo_test->event( val   = `FIELD`
                    t_arg = temp353 ).
    " behind what was typed in the same roundtrip
    ls_form = form( ).
    FIELD-SYMBOLS <temp355> LIKE LINE OF ls_form-t_element.
    DATA temp356 LIKE sy-tabix.
    temp356 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_text ASSIGNING <temp355>.
    sy-tabix = temp356.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `To: {ADDRESS-CITY}` act = <temp355>-text ).
    cl_abap_unit_assert=>assert_equals( exp = `To: {ADDRESS-CITY}` act = mo_test->model( `/MS_EDIT/TEXT` ) ).

    " a value is no property of a box: a hint, nothing changes
    DATA temp357 TYPE string_table.
    CLEAR temp357.
    INSERT `0` INTO TABLE temp357.
    mo_test->event( val   = `SELECT`
                    t_arg = temp357 ).
    ls_before = form( ).
    DATA temp359 TYPE string_table.
    CLEAR temp359.
    DATA temp58 LIKE LINE OF temp359.
    temp58 = |{ lv_field - 1 }|.
    INSERT temp58 INTO TABLE temp359.
    mo_test->event( val   = `FIELD`
                    t_arg = temp359 ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
  ENDMETHOD.

  METHOD field_table_and_column.
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lv_column TYPE i.
    " with no table selected a click on a table adds one, with its columns
    mo_test->event( `NEW` ).
    mo_test->set_model( path = `/MS_HEAD/DATA_CLASS`
                        val  = `ZABAPDOC_CL_ADOC_PDF_DEMO` ).
    mo_test->event( `APPLY` ).
    lv_table = field_index( path = `T_ITEMS`
                                  kind = `TABLE` ).
    DATA temp361 TYPE string_table.
    CLEAR temp361.
    DATA temp59 LIKE LINE OF temp361.
    temp59 = |{ lv_table - 1 }|.
    INSERT temp59 INTO TABLE temp361.
    mo_test->event( val   = `FIELD`
                    t_arg = temp361 ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp363> LIKE LINE OF ls_form-t_element.
    DATA temp364 LIKE sy-tabix.
    temp364 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp363>.
    sy-tabix = temp364.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `TABLE` act = <temp363>-type ).
    FIELD-SYMBOLS <temp365> LIKE LINE OF ls_form-t_element.
    DATA temp366 LIKE sy-tabix.
    temp366 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp365>.
    sy-tabix = temp366.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS` act = <temp365>-source ).
    FIELD-SYMBOLS <temp367> LIKE LINE OF ls_form-t_element.
    DATA temp368 LIKE sy-tabix.
    temp368 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp367>.
    sy-tabix = temp368.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( <temp367>-t_column ) ).
    FIELD-SYMBOLS <temp369> LIKE LINE OF ls_form-t_element.
    DATA temp370 LIKE sy-tabix.
    temp370 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp369>.
    sy-tabix = temp370.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp60> LIKE LINE OF <temp369>-t_column.
    DATA temp61 LIKE sy-tabix.
    temp61 = sy-tabix.
    READ TABLE <temp369>-t_column INDEX 1 ASSIGNING <temp60>.
    sy-tabix = temp61.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `POSNR` act = <temp60>-name ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/TABLE` ) ).

    " a column goes into the selected table once more
    lv_column = field_index( path = `MATNR`
                                   kind = `COLUMN` ).
    DATA temp371 TYPE string_table.
    CLEAR temp371.
    DATA temp62 LIKE LINE OF temp371.
    temp62 = |{ lv_column - 1 }|.
    INSERT temp62 INTO TABLE temp371.
    mo_test->event( val   = `FIELD`
                    t_arg = temp371 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp373> LIKE LINE OF ls_form-t_element.
    DATA temp374 LIKE sy-tabix.
    temp374 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp373>.
    sy-tabix = temp374.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 6 act = lines( <temp373>-t_column ) ).
    FIELD-SYMBOLS <temp375> LIKE LINE OF ls_form-t_element.
    DATA temp376 LIKE sy-tabix.
    temp376 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp375>.
    sy-tabix = temp376.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp63> LIKE LINE OF <temp375>-t_column.
    DATA temp64 LIKE sy-tabix.
    temp64 = sy-tabix.
    READ TABLE <temp375>-t_column INDEX 6 ASSIGNING <temp63>.
    sy-tabix = temp64.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = <temp63>-name ).

    " a position that is no field is ignored
    DATA temp377 TYPE string_table.
    CLEAR temp377.
    INSERT `99` INTO TABLE temp377.
    mo_test->event( val   = `FIELD`
                    t_arg = temp377 ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form act = form( ) ).
  ENDMETHOD.

  METHOD absolute_shows_the_canvas.
    " the sample has a flow: its third pane is the printout
    DATA ls_absolute TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lv_view TYPE string.
    DATA ls_flow TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp95 TYPE xsdboolean.
    temp95 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp95 ).

    DATA temp379 TYPE string_table.
    CLEAR temp379.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp379.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp379 ).
    ls_absolute = form( ).
    cl_abap_unit_assert=>assert_true( ls_absolute-absolute ).
    lv_view = mo_test->view_xml( ).
    DATA temp96 TYPE xsdboolean.
    temp96 = boolc( lv_view CS `xmlns:z2ui5_cci="z2ui5_cci.cc"` ).
    cl_abap_unit_assert=>assert_true( temp96 ).
    DATA temp97 TYPE xsdboolean.
    temp97 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp97 ).
    DATA temp98 TYPE xsdboolean.
    temp98 = boolc( lv_view CS `<core:HTML` ).
    cl_abap_unit_assert=>assert_false( temp98 ).

    " and back
    mo_test->event( `SAMPLE` ).
    ls_flow = form( ).
    cl_abap_unit_assert=>assert_false( ls_flow-absolute ).
    DATA temp99 TYPE xsdboolean.
    temp99 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp99 ).
    cl_abap_unit_assert=>assert_equals( exp = `[]` act = mo_test->model( `/MT_DESIGN` ) ).
  ENDMETHOD.

  METHOD canvas_rows_of_the_form.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lv_table TYPE i.
    DATA lt_value TYPE /z2ui5/cl_pdf_editor=>ty_t_value.
    DATA temp381 TYPE string_table.
    CLEAR temp381.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp381.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp381 ).
    ls_form = form( ).
    " one row per element, found again by its position
    cl_abap_unit_assert=>assert_equals( exp = `2` act = mo_test->model( `/MT_DESIGN/1/ID` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `RECT` act = mo_test->model( `/MT_DESIGN/1/TYPE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Address window` act = mo_test->model( `/MT_DESIGN/1/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `45.00` act = mo_test->model( `/MT_DESIGN/1/Y` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MT_DESIGN/0/EVERY_PAGE` ) ).
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    cl_abap_unit_assert=>assert_equals(
        exp = |POSNR\|Item\|15.00\|R\nMATNR\|Material\|35.00\|L\nARKTX\|Description\|0.00\|L\n| &&
              |LFIMG\|Quantity\|25.00\|R\nMEINS\|Unit\|15.00\|L|
        act = mo_test->model( |/MT_DESIGN/{ lv_table - 1 }/COLUMNS| ) ).
    DATA temp383 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp383 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element )
                                        act = lines( temp383->mt_design ) ).
    " what the placeholders show on the canvas
    DATA temp384 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp384 ?= mo_test->app( ).
    lt_value = temp384->mt_value.
    " - the sample values: the class sets none, so a text shows its name
    FIELD-SYMBOLS <temp385> LIKE LINE OF lt_value.
    DATA temp386 LIKE sy-tabix.
    temp386 = sy-tabix.
    READ TABLE lt_value WITH KEY path = `VBELN` ASSIGNING <temp385>.
    sy-tabix = temp386.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = <temp385>-value ).
    FIELD-SYMBOLS <temp387> LIKE LINE OF lt_value.
    DATA temp388 LIKE sy-tabix.
    temp388 = sy-tabix.
    READ TABLE lt_value WITH KEY path = `ADDRESS-CITY` ASSIGNING <temp387>.
    sy-tabix = temp388.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `CITY` act = <temp387>-value ).
  ENDMETHOD.

  METHOD canvas_moves_an_element.
    DATA lv_before TYPE string.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp389 TYPE string_table.
    CLEAR temp389.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp389.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp389 ).
    DATA temp391 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp391 ?= mo_test->app( ).
    lv_before = temp391->mv_preview.
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 35 ).
    mo_test->set_model( path = `/MT_DESIGN/7/Y`
                        val  = `183.25` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp392> LIKE LINE OF ls_form-t_element.
    DATA temp393 LIKE sy-tabix.
    temp393 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp392>.
    sy-tabix = temp393.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Closing` act = <temp392>-name ).
    FIELD-SYMBOLS <temp394> LIKE LINE OF ls_form-t_element.
    DATA temp395 LIKE sy-tabix.
    temp395 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp394>.
    sy-tabix = temp395.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 35 act = <temp394>-x ).
    FIELD-SYMBOLS <temp396> LIKE LINE OF ls_form-t_element.
    DATA temp397 LIKE sy-tabix.
    temp397 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp396>.
    sy-tabix = temp397.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `183.25` act = |{ <temp396>-y }| ).
    " everything the canvas does not draw is still there
    FIELD-SYMBOLS <temp398> LIKE LINE OF ls_form-t_element.
    DATA temp399 LIKE sy-tabix.
    temp399 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp398>.
    sy-tabix = temp399.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Helvetica` act = <temp398>-font ).
    FIELD-SYMBOLS <temp400> LIKE LINE OF ls_form-t_element.
    DATA temp401 LIKE sy-tabix.
    temp401 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 6 ASSIGNING <temp400>.
    sy-tabix = temp401.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( <temp400>-t_column ) ).
    " a drag needs no file: the printout is made when somebody looks at it
    DATA temp402 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp402 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = lv_before
                                        act = temp402->mv_preview ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    DATA temp403 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp403 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before
                                         act = temp403->mv_preview ).
    " or downloads it: the file is the form as it is drawn now
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    DATA temp404 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp404 ?= mo_test->app( ).
    lv_before = temp404->mv_preview.
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 50 ).
    mo_test->event( `DESIGN` ).
    mo_test->event( `DOWNLOAD` ).
    DATA temp100 TYPE xsdboolean.
    temp100 = boolc( mo_test->response( ) CS `DOWNLOAD_B64_FILE` ).
    cl_abap_unit_assert=>assert_true( temp100 ).
    DATA temp405 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp405 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before
                                         act = temp405->mv_preview ).
  ENDMETHOD.

  METHOD canvas_removes_and_adds.
    DATA lt_design TYPE /z2ui5/cl_pdf_editor=>ty_t_design.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp406 TYPE string_table.
    CLEAR temp406.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp406.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp406 ).
    " the headline is selected, the canvas removes the box before it and
    " draws a new text
    DATA temp408 TYPE string_table.
    CLEAR temp408.
    INSERT `3` INTO TABLE temp408.
    mo_test->event( val   = `SELECT`
                    t_arg = temp408 ).
    DATA temp410 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp410 ?= mo_test->app( ).
    lt_design = temp410->mt_design.
    DELETE lt_design INDEX 2.
    DATA temp411 TYPE /z2ui5/cl_cci_pdf_designer=>ty_s_element.
    CLEAR temp411.
    temp411-type = zabapdoc_cl_adoc_pdf_form=>cs_type-text.
    temp411-name = `field1`.
    temp411-x = 30.
    temp411-y = 200.
    temp411-w = 45.
    temp411-h = 10.
    temp411-text = `Drawn`.
    temp411-size = 13.
    INSERT temp411 INTO TABLE lt_design.
    mo_test->set_model( path = `/MT_DESIGN`
                        val  = lt_design ).
    mo_test->event( `DESIGN` ).

    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 8 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp412> LIKE LINE OF ls_form-t_element.
    DATA temp413 LIKE sy-tabix.
    temp413 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp412>.
    sy-tabix = temp413.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Address` act = <temp412>-name ).
    FIELD-SYMBOLS <temp414> LIKE LINE OF ls_form-t_element.
    DATA temp415 LIKE sy-tabix.
    temp415 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp414>.
    sy-tabix = temp415.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Drawn` act = <temp414>-text ).
    FIELD-SYMBOLS <temp416> LIKE LINE OF ls_form-t_element.
    DATA temp417 LIKE sy-tabix.
    temp417 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp416>.
    sy-tabix = temp417.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 200 act = <temp416>-y ).
    " the selection followed its element one row up
    cl_abap_unit_assert=>assert_equals( exp = `Headline` act = mo_test->model( `/MS_EDIT/NAME` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Information` act = mo_test->model( `/MT_LIST/2/HIGHLIGHT` ) ).
    " and the rows are numbered again
    cl_abap_unit_assert=>assert_equals( exp = `8` act = mo_test->model( `/MT_DESIGN/7/ID` ) ).
  ENDMETHOD.

  METHOD canvas_columns.
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lt_column TYPE zabapdoc_cl_adoc_pdf_form=>ty_t_column.
    DATA temp418 TYPE string_table.
    CLEAR temp418.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp418.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp418 ).
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    mo_test->set_model( path = |/MT_DESIGN/{ lv_table - 1 }/COLUMNS|
                        val  = |POSNR\|Pos\|20\|R\nARKTX\|Text\|wide\|\n\n\|New\|12.5\|C| ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp420> LIKE LINE OF ls_form-t_element.
    DATA temp421 LIKE sy-tabix.
    temp421 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_table ASSIGNING <temp420>.
    sy-tabix = temp421.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lt_column = <temp420>-t_column.
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( lt_column ) ).
    FIELD-SYMBOLS <temp422> LIKE LINE OF lt_column.
    DATA temp423 LIKE sy-tabix.
    temp423 = sy-tabix.
    READ TABLE lt_column INDEX 1 ASSIGNING <temp422>.
    sy-tabix = temp423.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Pos` act = <temp422>-title ).
    FIELD-SYMBOLS <temp424> LIKE LINE OF lt_column.
    DATA temp425 LIKE sy-tabix.
    temp425 = sy-tabix.
    READ TABLE lt_column INDEX 1 ASSIGNING <temp424>.
    sy-tabix = temp425.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 20 act = <temp424>-width ).
    " a width that is no number is none, an alignment that is missing is left
    FIELD-SYMBOLS <temp426> LIKE LINE OF lt_column.
    DATA temp427 LIKE sy-tabix.
    temp427 = sy-tabix.
    READ TABLE lt_column INDEX 2 ASSIGNING <temp426>.
    sy-tabix = temp427.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 0 act = <temp426>-width ).
    FIELD-SYMBOLS <temp428> LIKE LINE OF lt_column.
    DATA temp429 LIKE sy-tabix.
    temp429 = sy-tabix.
    READ TABLE lt_column INDEX 2 ASSIGNING <temp428>.
    sy-tabix = temp429.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `L` act = <temp428>-align ).
    FIELD-SYMBOLS <temp430> LIKE LINE OF lt_column.
    DATA temp431 LIKE sy-tabix.
    temp431 = sy-tabix.
    READ TABLE lt_column INDEX 3 ASSIGNING <temp430>.
    sy-tabix = temp431.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_initial( <temp430>-name ).
    FIELD-SYMBOLS <temp432> LIKE LINE OF lt_column.
    DATA temp433 LIKE sy-tabix.
    temp433 = sy-tabix.
    READ TABLE lt_column INDEX 3 ASSIGNING <temp432>.
    sy-tabix = temp433.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `12.50` act = |{ <temp432>-width }| ).
    FIELD-SYMBOLS <temp434> LIKE LINE OF lt_column.
    DATA temp435 LIKE sy-tabix.
    temp435 = sy-tabix.
    READ TABLE lt_column INDEX 3 ASSIGNING <temp434>.
    sy-tabix = temp435.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `C` act = <temp434>-align ).
  ENDMETHOD.

  METHOD canvas_and_properties.
    " the closing line is selected and dragged; its properties on screen
    " still say where it was - they do not put it back
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp436 TYPE string_table.
    CLEAR temp436.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp436.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp436 ).
    DATA temp438 TYPE string_table.
    CLEAR temp438.
    INSERT `7` INTO TABLE temp438.
    mo_test->event( val   = `SELECT`
                    t_arg = temp438 ).
    cl_abap_unit_assert=>assert_equals( exp = `156.00` act = mo_test->model( `/MS_EDIT/Y` ) ).
    mo_test->set_model( path = `/MT_DESIGN/7/Y`
                        val  = 200 ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp440> LIKE LINE OF ls_form-t_element.
    DATA temp441 LIKE sy-tabix.
    temp441 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp440>.
    sy-tabix = temp441.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 200 act = <temp440>-y ).
    cl_abap_unit_assert=>assert_equals( exp = `200.00` act = mo_test->model( `/MS_EDIT/Y` ) ).

    " typed and drawn in one roundtrip: both arrive
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Typed` ).
    mo_test->set_model( path = `/MT_DESIGN/7/X`
                        val  = 40 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp442> LIKE LINE OF ls_form-t_element.
    DATA temp443 LIKE sy-tabix.
    temp443 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp442>.
    sy-tabix = temp443.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Typed` act = <temp442>-text ).
    FIELD-SYMBOLS <temp444> LIKE LINE OF ls_form-t_element.
    DATA temp445 LIKE sy-tabix.
    temp445 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp444>.
    sy-tabix = temp445.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 40 act = <temp444>-x ).
    FIELD-SYMBOLS <temp446> LIKE LINE OF ls_form-t_element.
    DATA temp447 LIKE sy-tabix.
    temp447 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp446>.
    sy-tabix = temp447.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 200 act = <temp446>-y ).

    " a position typed into the properties moves the element on the canvas
    mo_test->set_model( path = `/MS_EDIT/Y`
                        val  = 210 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp448> LIKE LINE OF ls_form-t_element.
    DATA temp449 LIKE sy-tabix.
    temp449 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp448>.
    sy-tabix = temp449.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 210 act = <temp448>-y ).
    cl_abap_unit_assert=>assert_equals( exp = `210.00` act = mo_test->model( `/MT_DESIGN/7/Y` ) ).
  ENDMETHOD.

  METHOD canvas_before_any_event.
    " a button pressed before the canvas raised its own event: what was
    " drawn is not lost
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp450 TYPE string_table.
    CLEAR temp450.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp450.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp450 ).
    mo_test->set_model( path = `/MT_DESIGN/1/W`
                        val  = 90 ).
    mo_test->event( `ADD_LINE` ).
    " the new line went in behind the selected element, before the box
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 9 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp452> LIKE LINE OF ls_form-t_element.
    DATA temp453 LIKE sy-tabix.
    temp453 = sy-tabix.
    READ TABLE ls_form-t_element WITH KEY name = `Address window` ASSIGNING <temp452>.
    sy-tabix = temp453.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 90 act = <temp452>-w ).
  ENDMETHOD.

  METHOD printout_instead_of_canvas.
    DATA lv_view TYPE string.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp454 TYPE string_table.
    CLEAR temp454.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp454.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp454 ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    lv_view = mo_test->view_xml( ).
    DATA temp101 TYPE xsdboolean.
    temp101 = boolc( lv_view CS `<core:HTML` ).
    cl_abap_unit_assert=>assert_true( temp101 ).
    DATA temp102 TYPE xsdboolean.
    temp102 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp102 ).
    DATA temp456 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp456 ?= mo_test->app( ).
    DATA temp103 TYPE xsdboolean.
    temp103 = boolc( temp456->mv_preview CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true(
        temp103 ).

    " there is no canvas on screen: its rows are nobody's to change
    mo_test->set_model( path = `/MT_DESIGN/1/W`
                        val  = 90 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp457> LIKE LINE OF ls_form-t_element.
    DATA temp458 LIKE sy-tabix.
    temp458 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp457>.
    sy-tabix = temp458.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 85 act = <temp457>-w ).

    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    DATA temp104 TYPE xsdboolean.
    temp104 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp104 ).
  ENDMETHOD.

  METHOD view_stays_with_the_sample.
    DATA lv_view TYPE string.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.

    " the printout of a drawn form, chosen with the switch
    DATA temp459 TYPE string_table.
    CLEAR temp459.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp459.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp459 ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `CANVAS` act = lo_app->mv_view ).
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    lv_view = mo_test->view_xml( ).
    DATA temp105 TYPE xsdboolean.
    temp105 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp105 ).

    " a form of the flow has the printout only, and the switch says so
    DATA temp461 TYPE string_table.
    CLEAR temp461.
    INSERT `PAYMENT_ADVICE` INTO TABLE temp461.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp461 ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF` act = lo_app->mv_view ).
    DATA temp106 TYPE xsdboolean.
    temp106 = boolc( mo_test->view_xml( ) CS `<SegmentedButton` ).
    cl_abap_unit_assert=>assert_true( temp106 ).

    " the next drawn form opens as the printout still - the choice stays
    DATA temp463 TYPE string_table.
    CLEAR temp463.
    INSERT `STATEMENT` INTO TABLE temp463.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp463 ).
    lv_view = mo_test->view_xml( ).
    DATA temp107 TYPE xsdboolean.
    temp107 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_false( temp107 ).
    lo_app ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF` act = lo_app->mv_view ).

    " and back to the canvas
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `CANVAS` ).
    mo_test->event( `VIEW` ).
    DATA temp108 TYPE xsdboolean.
    temp108 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp108 ).
  ENDMETHOD.

  METHOD layout_is_a_form_property.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
    DATA temp109 TYPE xsdboolean.
    temp109 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp109 ).
    DATA temp465 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp465 ?= mo_test->app( ).
    cl_abap_unit_assert=>assert_equals( exp = lines( ls_form-t_element )
                                        act = lines( temp465->mt_design ) ).
    " a new form keeps the layout
    mo_test->event( `NEW` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
  ENDMETHOD.

  METHOD add_on_the_canvas.
    " a new element of an absolute form has a place and a size
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp466 TYPE string_table.
    CLEAR temp466.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp466.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp466 ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( `ADD_LINE` ).
    mo_test->event( `ADD_TABLE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp468> LIKE LINE OF ls_form-t_element.
    DATA temp469 LIKE sy-tabix.
    temp469 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp468>.
    sy-tabix = temp469.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 20 act = <temp468>-x ).
    FIELD-SYMBOLS <temp470> LIKE LINE OF ls_form-t_element.
    DATA temp471 LIKE sy-tabix.
    temp471 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp470>.
    sy-tabix = temp471.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 20 act = <temp470>-y ).
    FIELD-SYMBOLS <temp472> LIKE LINE OF ls_form-t_element.
    DATA temp473 LIKE sy-tabix.
    temp473 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp472>.
    sy-tabix = temp473.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 80 act = <temp472>-w ).
    FIELD-SYMBOLS <temp474> LIKE LINE OF ls_form-t_element.
    DATA temp475 LIKE sy-tabix.
    temp475 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp474>.
    sy-tabix = temp475.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 100 act = <temp474>-w ).
    FIELD-SYMBOLS <temp476> LIKE LINE OF ls_form-t_element.
    DATA temp477 LIKE sy-tabix.
    temp477 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp476>.
    sy-tabix = temp477.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 20 act = <temp476>-h ).
    " and position and width are among its properties
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/POSITION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/FIXED` ) ).
  ENDMETHOD.

  METHOD code_is_the_method_get.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code LIKE lo_app->mv_code.
    DATA lt_line TYPE string_table.
    DATA lv_line TYPE string.
    DATA lv_call LIKE lo_app->mv_call.
    DATA lv_popup TYPE string.
    " Export shows the whole class: the definition as it is in the editor,
    " and an implementation with the form in its get( ) - and how to print
    mo_test->event( `CODE` ).
    DATA temp478 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp478 ?= mo_test->app( ).
    lo_app = temp478.
    lv_code = lo_app->mv_code.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_code
                                                    sub = lo_app->mv_definition ) ).
    DATA temp110 TYPE xsdboolean.
    temp110 = boolc( lv_code CS |ENDCLASS.\n\nCLASS zcl_delivery_note IMPLEMENTATION.\n\n| ).
    cl_abap_unit_assert=>assert_true( temp110 ).
    DATA temp111 TYPE xsdboolean.
    temp111 = boolc( lv_code CS |  METHOD zabapdoc_if_adoc_pdf_data~get.\n\n    result = `<form version="1">| ).
    cl_abap_unit_assert=>assert_true( temp111 ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `~get.` ) ).
    " the class names the form: the text carries neither name
    DATA temp112 TYPE xsdboolean.
    temp112 = boolc( lv_code CS `DATA_CLASS` ).
    cl_abap_unit_assert=>assert_false( temp112 ).
    " nothing a line of source could not hold, nothing a system would trim
    SPLIT lv_code AT |\n| INTO TABLE lt_line.
    LOOP AT lt_line INTO lv_line.
      DATA temp113 TYPE xsdboolean.
      temp113 = boolc( strlen( lv_line ) <= 130 ).
      cl_abap_unit_assert=>assert_true( temp113 ).
      cl_abap_unit_assert=>assert_differs( exp = ` ` act = substring( val = lv_line && `.` off = strlen( lv_line ) ) ).
    ENDLOOP.

    " the call: an instance, a value for every attribute, one call
    lv_call = lo_app->mv_call.
    DATA temp114 TYPE xsdboolean.
    temp114 = boolc( lv_call CS |DATA(lo_form) = NEW zcl_delivery_note( ).\n| ).
    cl_abap_unit_assert=>assert_true( temp114 ).
    DATA temp115 TYPE xsdboolean.
    temp115 = boolc( lv_call CS |lo_form->vbeln = `...`.\n| ).
    cl_abap_unit_assert=>assert_true( temp115 ).
    DATA temp116 TYPE xsdboolean.
    temp116 = boolc( lv_call CS |lo_form->address-city = `...`.\n| ).
    cl_abap_unit_assert=>assert_true( temp116 ).
    DATA temp117 TYPE xsdboolean.
    temp117 = boolc( lv_call CS |INSERT VALUE #( posnr = 1\n| ).
    cl_abap_unit_assert=>assert_true( temp117 ).
    DATA temp118 TYPE xsdboolean.
    temp118 = boolc( lv_call CS |DATA(lv_pdf) = zabapdoc_cl_adoc_pdf_form=>print( lo_form ).\n| ).
    cl_abap_unit_assert=>assert_true( temp118 ).

    " on screen as source, each with its copy button - the call also for
    " a release before 7.40
    lv_popup = mo_test->popup_xml( ).
    cl_abap_unit_assert=>assert_equals( exp = 3 act = count( val = lv_popup sub = `<code:CodeEditor` ) ).
    DATA temp119 TYPE xsdboolean.
    temp119 = boolc( lv_popup CS `CODE_COPY` ).
    cl_abap_unit_assert=>assert_true( temp119 ).
    DATA temp120 TYPE xsdboolean.
    temp120 = boolc( lv_popup CS `CALL_COPY` ).
    cl_abap_unit_assert=>assert_true( temp120 ).
    DATA temp121 TYPE xsdboolean.
    temp121 = boolc( lv_popup CS `type="Information"` ).
    cl_abap_unit_assert=>assert_true( temp121 ).
  ENDMETHOD.

  METHOD code_reads_as_the_form.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_read TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a text with everything a literal and XML have a meaning for
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = |a `tick` and ``two``, <b> & "c" 'd'\nnext line \{VBELN\} `| ).
    mo_test->event( `APPLY` ).
    DATA temp479 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp479 ?= mo_test->app( ).
    lo_app = temp479.
    ls_form = lo_app->form( ).
    ls_read = zabapdoc_cl_adoc_pdf_form=>parse( zabapdoc_cl_adoc_pdf_source=>form_text( lo_app->code( ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = ls_read-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-footer act = ls_read-footer ).
    cl_abap_unit_assert=>assert_initial( ls_read-data_class ).
  ENDMETHOD.

  METHOD code_in_statements.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code TYPE string.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_read TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a long form - one with an image - is more literals than one
    " expression should chain: a statement per hundred
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = repeat( val = `0123456789 `
                                       occ = 2500 ) ).
    mo_test->event( `APPLY` ).
    DATA temp480 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp480 ?= mo_test->app( ).
    lo_app = temp480.
    lv_code = lo_app->code( ).
    DATA temp122 TYPE xsdboolean.
    temp122 = boolc( count( val = lv_code sub = `result = result &&` ) >= 2 ).
    cl_abap_unit_assert=>assert_true( temp122 ).
    ls_form = lo_app->form( ).
    ls_read = zabapdoc_cl_adoc_pdf_form=>parse( zabapdoc_cl_adoc_pdf_source=>form_text( lv_code ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = ls_read-t_element ).
  ENDMETHOD.

  METHOD code_is_copied.
    DATA lv_response TYPE string.
    mo_test->event( `CODE` ).
    mo_test->event( `CODE_COPY` ).
    lv_response = mo_test->response( ).
    DATA temp123 TYPE xsdboolean.
    temp123 = boolc( lv_response CS `CLIPBOARD_COPY` ).
    cl_abap_unit_assert=>assert_true( temp123 ).
    DATA temp124 TYPE xsdboolean.
    temp124 = boolc( lv_response CS `zcl_delivery_note IMPLEMENTATION` ).
    cl_abap_unit_assert=>assert_true( temp124 ).
    mo_test->event( `CALL_COPY` ).
    lv_response = mo_test->response( ).
    DATA temp125 TYPE xsdboolean.
    temp125 = boolc( lv_response CS `CLIPBOARD_COPY` ).
    cl_abap_unit_assert=>assert_true( temp125 ).
    DATA temp126 TYPE xsdboolean.
    temp126 = boolc( lv_response CS `=>print( lo_form )` ).
    cl_abap_unit_assert=>assert_true( temp126 ).
  ENDMETHOD.

  METHOD paste_opens_a_form.
    DATA lv_source TYPE string.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->event( `PASTE` ).
    DATA temp127 TYPE xsdboolean.
    temp127 = boolc( mo_test->popup_xml( ) CS `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_true( temp127 ).
    " the method of another form, as it was copied out of a class
    lv_source = |  METHOD zif_any~get.\n\n    result = `<form version="1"><FORMAT>A5</FORMAT><ABSOLUTE>X</ABSO` &&\n| &&
                      |             `LUTE><T_ELEMENT><item><TYPE>TEXT</TYPE><TEXT>Pasted</TEXT><X>10.00</X></item>` &&\n| &&
                      |             `</T_ELEMENT></form>`.\n\n  ENDMETHOD.\n|.
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_source ).
    mo_test->event( `PASTE_OPEN` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = ls_form-format ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp481> LIKE LINE OF ls_form-t_element.
    DATA temp482 LIKE sy-tabix.
    temp482 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp481>.
    sy-tabix = temp482.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Pasted` act = <temp481>-text ).
    FIELD-SYMBOLS <temp483> LIKE LINE OF ls_form-t_element.
    DATA temp484 LIKE sy-tabix.
    temp484 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp483>.
    sy-tabix = temp484.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 10 act = <temp483>-x ).
    " a method alone: the class in the editor is still the class of the form
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_DELIVERY_NOTE` act = ls_form-data_class ).
    " an absolute form: the canvas
    DATA temp128 TYPE xsdboolean.
    temp128 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp128 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD paste_that_is_no_form.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = `result = 'something else'.` ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    " what was on screen is still there
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( ls_form-t_element ) ).
  ENDMETHOD.

  METHOD an_adobe_form.
    DATA lv_page TYPE string.
    lv_page = page.
    IF lv_page IS INITIAL.
      lv_page = `<contentArea x="20mm" y="30mm" w="170mm" h="237mm"/><medium stock="a4" short="210mm" long="297mm"/>`.
    ENDIF.
    result =
      `<?xml version="1.0" encoding="UTF-8"?><xdp:xdp xmlns:xdp="http://ns.adobe.com/xdp/">` &&
      `<template xmlns="http://www.xfa.org/schema/xfa-template/3.3/"><subform name="form1" layout="tb">` &&
      `<pageSet><pageArea name="Page1" id="Page1">` && lv_page && `</pageArea></pageSet>` &&
      `<subform name="Body" layout="tb" w="170mm">` &&
      `<field name="NAME" w="90mm" h="8mm"><ui><textEdit/></ui><caption reserve="30mm"><value><text>Name</text></value>` &&
      `</caption><bind match="dataRef" ref="$.HEAD.NAME1"/></field>` &&
      `<field name="Calc" w="50mm" h="6mm"><ui><textEdit/></ui><bind match="dataRef" ref="$.TOTAL"/>` &&
      `<event activity="initialize"><script contentType="application/x-javascript">this.rawValue = 1;</script></event>` &&
      `</field>` &&
      `<subform name="Items" layout="table" columnWidths="30mm 140mm">` &&
      `<subform name="Head" layout="row"><draw name="H1" h="7mm"><value><text>Pos</text></value></draw>` &&
      `<draw name="H2" h="7mm"><value><text>Text</text></value></draw></subform>` &&
      `<subform name="DATA" layout="row"><occur min="0" max="-1"/><bind match="dataRef" ref="$.T_ITEMS.DATA[*]"/>` &&
      `<field name="POSNR" h="7mm"><ui><textEdit/></ui><bind match="dataRef" ref="$.POSNR"/></field>` &&
      `<field name="ARKTX" h="7mm"><ui><textEdit/></ui><bind match="dataRef" ref="$.ARKTX"/></field>` &&
      `</subform></subform>` &&
      `<draw name="Far" x="0mm" y="0mm" w="150mm" h="6mm"><value><text>Thank you</text></value></draw>` &&
      `</subform></subform></template></xdp:xdp>`.
  ENDMETHOD.

  METHOD adobe_form_is_a_form.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_note TYPE i.
    DATA lv_calc TYPE i.
    mo_test->event( `PASTE` ).
    DATA temp129 TYPE xsdboolean.
    temp129 = boolc( mo_test->popup_xml( ) CS `xdp` ).
    cl_abap_unit_assert=>assert_true( temp129 ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_adobe_form( ) ).
    mo_test->event( `PASTE_OPEN` ).

    " the layout as an absolute form on the canvas: caption, value, the
    " field with the script, the table and the text below it
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
    cl_abap_unit_assert=>assert_equals( exp = `A4` act = ls_form-format ).
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp485> LIKE LINE OF ls_form-t_element.
    DATA temp486 LIKE sy-tabix.
    temp486 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp485>.
    sy-tabix = temp486.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `{HEAD-NAME1}` act = <temp485>-text ).
    FIELD-SYMBOLS <temp487> LIKE LINE OF ls_form-t_element.
    DATA temp488 LIKE sy-tabix.
    temp488 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp487>.
    sy-tabix = temp488.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS` act = <temp487>-source ).
    DATA temp130 TYPE xsdboolean.
    temp130 = boolc( mo_test->view_xml( ) CS `<z2ui5_cci:PdfDesigner` ).
    cl_abap_unit_assert=>assert_true( temp130 ).

    " a template has no class: one for what it binds is the model
    DATA temp489 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp489 ?= mo_test->app( ).
    lo_app = temp489.
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_MY_FORM` act = ls_form-data_class ).
    cl_abap_unit_assert=>assert_initial( zabapdoc_cl_adoc_pdf_source=>check( lo_app->mv_definition ) ).
    DATA temp131 TYPE xsdboolean.
    temp131 = boolc( field_index( path = `HEAD-NAME1`
kind = zabapdoc_cl_adoc_pdf_form=>cs_field_kind-value ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp131 ).
    DATA temp132 TYPE xsdboolean.
    temp132 = boolc( field_index( path = `T_ITEMS`
kind = zabapdoc_cl_adoc_pdf_form=>cs_field_kind-table ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp132 ).
    " and the form names nothing that class does not declare
    cl_abap_unit_assert=>assert_initial( lo_app->mv_unknown_all ).

    " what the form has no counterpart for is a row of Check, and leads to
    " the element it is about
    cl_abap_unit_assert=>assert_equals( exp = `Check (1)` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
    DATA temp490 LIKE sy-subrc.
    READ TABLE lo_app->mt_problem WITH KEY info = `Adobe form` TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      temp490 = sy-tabix.
    ELSE.
      temp490 = 0.
    ENDIF.
    lv_note = temp490.
    FIELD-SYMBOLS <temp491> LIKE LINE OF lo_app->mt_problem.
    DATA temp492 LIKE sy-tabix.
    temp492 = sy-tabix.
    READ TABLE lo_app->mt_problem INDEX lv_note ASSIGNING <temp491>.
    sy-tabix = temp492.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Calc: its script is not taken over` act = <temp491>-text ).
    DATA temp493 LIKE sy-subrc.
    READ TABLE ls_form-t_element WITH KEY name = `Calc` TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      temp493 = sy-tabix.
    ELSE.
      temp493 = 0.
    ENDIF.
    lv_calc = temp493.
    FIELD-SYMBOLS <temp494> LIKE LINE OF lo_app->mt_problem.
    DATA temp495 LIKE sy-tabix.
    temp495 = sy-tabix.
    READ TABLE lo_app->mt_problem INDEX lv_note ASSIGNING <temp494>.
    sy-tabix = temp495.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = lv_calc act = <temp494>-element ).
    mo_test->event( `CHECK` ).
    DATA temp496 TYPE string_table.
    CLEAR temp496.
    DATA temp65 LIKE LINE OF temp496.
    temp65 = |{ lv_note - 1 }|.
    INSERT temp65 INTO TABLE temp496.
    mo_test->event( val   = `CHECK_GO`
                    t_arg = temp496 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( |/MT_LIST/{ lv_calc - 1 }/SELECTED| ) ).

    " it is printed as any other form
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    DATA temp133 TYPE xsdboolean.
    temp133 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `src="data:application/pdf;base64,JVBERi0x` ).
    cl_abap_unit_assert=>assert_true( temp133 ).

    " the notes are of that form: another one starts without them
    DATA temp498 TYPE string_table.
    CLEAR temp498.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery INTO TABLE temp498.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp498 ).
    DATA temp500 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp500 ?= mo_test->app( ).
    lo_app = temp500.
    cl_abap_unit_assert=>assert_initial( lo_app->mt_problem ).
  ENDMETHOD.

  METHOD adobe_form_as_a_file.
    DATA lv_file TYPE string.
    " the XDP file itself, as transaction SFP downloads it
    mo_test->event( `PASTE` ).
    lv_file = `data:application/octet-stream;base64,` && zabapdoc_cl_adoc_pdf_context=>conv_encode_x_base64(
                  zabapdoc_cl_adoc_pdf_context=>conv_get_xstring_by_string( an_adobe_form( ) ) ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = lv_file ).
    mo_test->event( `PASTE_FILE` ).
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( form( )-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_MY_FORM` act = form( )-data_class ).
  ENDMETHOD.

  METHOD adobe_form_of_its_own_size.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    " a label of 80 x 62 mm: no format of the select has that size
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_adobe_form( `<contentArea x="4mm" y="4mm" w="72mm" h="54mm"/>` &&
                                              `<medium short="62mm" long="80mm" orientation="landscape"/>` ) ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = `80x62` act = form( )-format ).
    " the select has an item for it, or it would put the form back onto A4
    mo_test->event( `PANE_FORM` ).
    DATA temp134 TYPE xsdboolean.
    temp134 = boolc( mo_test->view_xml( ) CS `key="80x62"` ).
    cl_abap_unit_assert=>assert_true( temp134 ).
    cl_abap_unit_assert=>assert_equals( exp = `80x62` act = mo_test->model( `/MS_HEAD/FORMAT` ) ).
    " and Check measures with it: the text of 150 mm is wider than the label
    DATA temp501 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp501 ?= mo_test->app( ).
    lo_app = temp501.
    DATA temp135 TYPE xsdboolean.
    DATA temp11 LIKE sy-subrc.
    READ TABLE lo_app->mt_problem WITH KEY text = `Stands outside the page of 80.00 x 62.00 mm` info = `Far` TRANSPORTING NO FIELDS.
    temp11 = sy-subrc.
    temp135 = boolc( temp11 = 0 ).
    cl_abap_unit_assert=>assert_true( temp135 ).
  ENDMETHOD.

  METHOD adobe_form_that_is_broken.
    " a template without a subform: said, and what was on screen stays
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = `<template xmlns="http://www.xfa.org/schema/xfa-template/3.3/"></template>` ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( form( )-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_DELIVERY_NOTE` act = form( )-data_class ).
  ENDMETHOD.

  METHOD an_interface.
    result = `<?xml version="1.0" encoding="utf-8"?>` &&
             `<abapGit version="v1.0.0" serializer="LCL_OBJECT_SFPI" serializer_version="v1.0.0">` &&
             `<asx:abap version="1.0" xmlns:asx="http://www.sap.com/abapxml"><asx:values/>` &&
             `<asx:heap xmlns:cls="http://www.sap.com/abapxml/classes/global">` &&
             `<cls:CL_FP_PARAMETERS id="o4"><CL_FP_PARAMETERS classVersion="1"><IMPORT_PARAMETERS>` &&
             |<SFPIOPAR><NAME>{ name }</NAME><TYPING>TYPE</TYPING><TYPENAME>{ type }</TYPENAME><OPTIONAL/></SFPIOPAR>| &&
             `</IMPORT_PARAMETERS></CL_FP_PARAMETERS></cls:CL_FP_PARAMETERS>` &&
             `</asx:heap></asx:abap></abapGit>`.
  ENDMETHOD.

  METHOD dash_leading_and_pages.
    DATA lv_index TYPE i.
    DATA ls_element TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a text at a place has a line distance, and what is on every page
    " can be on some of them
    DATA temp502 TYPE string_table.
    CLEAR temp502.
    INSERT `1` INTO TABLE temp502.
    mo_test->event( val   = `SELECT`
                    t_arg = temp502 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/LEADING` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/DASH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/PAGES` ) ).
    mo_test->set_model( path = `/MS_EDIT/LEADING`
                        val  = `1.5` ).
    mo_test->set_model( path = `/MS_EDIT/EVERY_PAGE`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/PAGES` ) ).
    mo_test->set_model( path = `/MS_EDIT/PAGES`
                        val  = `LAST` ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp504> LIKE LINE OF ls_form-t_element.
    DATA temp505 LIKE sy-tabix.
    temp505 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp504>.
    sy-tabix = temp505.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_element = <temp504>.
    cl_abap_unit_assert=>assert_equals( exp = `1.50` act = |{ ls_element-leading }| ).
    cl_abap_unit_assert=>assert_equals( exp = `LAST` act = ls_element-pages ).
    cl_abap_unit_assert=>assert_equals( exp = `LAST` act = mo_test->model( `/MS_EDIT/PAGES` ) ).

    " a line can be dashed
    mo_test->event( `ADD_LINE` ).
    lv_index = lines( form( )-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/DASH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/LEADING` ) ).
    mo_test->set_model( path = `/MS_EDIT/DASH`
                        val  = `2` ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lv_index act = lines( ls_form-t_element ) ).
    CLEAR lv_index.
    LOOP AT ls_form-t_element INTO ls_element WHERE type = zabapdoc_cl_adoc_pdf_form=>cs_type-line AND dash = 2.
      lv_index = lv_index + 1.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lv_index ).
  ENDMETHOD.

  METHOD adobe_form_names_its_class.
    DATA lv_file TYPE string.
    " the class is named after the file of the layout, in its namespace
    mo_test->event( `PASTE` ).
    lv_file = `data:application/octet-stream;base64,` && zabapdoc_cl_adoc_pdf_context=>conv_encode_x_base64(
                  zabapdoc_cl_adoc_pdf_context=>conv_get_xstring_by_string( an_adobe_form( ) ) ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `C:\fakepath\zsd_invoice-2.sfpf.xdp` ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = lv_file ).
    mo_test->event( `PASTE_FILE` ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_SD_INVOICE_2` act = form( )-data_class ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_sd_invoice_2` act = mo_test->model( `/MV_TITLE` ) ).

    " a name of another namespace goes into Z, and a long one is cut
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `fp_delivery_note_of_the_warehouse.xdp` ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = lv_file ).
    mo_test->event( `PASTE_FILE` ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_FP_DELIVERY_NOTE_OF_THE_WA` act = form( )-data_class ).

    " what is pasted has no file: the name of the template says nothing
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_adobe_form( ) ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_MY_FORM` act = form( )-data_class ).
  ENDMETHOD.

  METHOD adobe_form_asks_first.
    " a form with changes is not replaced without a word
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_adobe_form( ) ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp136 TYPE xsdboolean.
    temp136 = boolc( mo_test->popup_xml( ) CS `Replace the form?` ).
    cl_abap_unit_assert=>assert_true( temp136 ).
    cl_abap_unit_assert=>assert_equals( exp = 12 act = lines( form( )-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_DELIVERY_NOTE` act = form( )-data_class ).
    mo_test->event( `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( form( )-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_MY_FORM` act = form( )-data_class ).

    " so is the source of a class - and what is no form is said before
    " anything is asked
    mo_test->event( `ADD_TEXT` ).
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = `no class at all` ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp137 TYPE xsdboolean.
    temp137 = boolc( mo_test->popup_xml( ) CS `Replace the form?` ).
    cl_abap_unit_assert=>assert_false( temp137 ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = a_class( ) ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp138 TYPE xsdboolean.
    temp138 = boolc( mo_test->popup_xml( ) CS `Replace the form?` ).
    cl_abap_unit_assert=>assert_true( temp138 ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_MY_FORM` act = form( )-data_class ).
    mo_test->event( `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_NOT_HERE` act = form( )-data_class ).
  ENDMETHOD.

  METHOD adobe_form_notes_in_draft.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    DATA lv_draft TYPE string.
    " what the import left out is in the draft, a line behind the class
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_adobe_form( ) ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp506 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp506 ?= mo_test->app( ).
    lo_app = temp506.
    lv_draft = lo_app->ms_draft-value.
    cl_abap_unit_assert=>assert_equals( exp = |{ lo_app->code( ) }\n" Adobe form: Calc: its script is not taken over|
                                        act = lv_draft ).

    " another session: the draft brings the form and what Check said of it
    DATA temp507 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp507 TYPE /z2ui5/cl_pdf_editor.
    lo_fresh = /z2ui5/cl_ui5_test=>start( temp507 ).
    DATA temp508 TYPE string_table.
    CLEAR temp508.
    INSERT lv_draft INTO TABLE temp508.
    lo_fresh->event( val   = `DRAFT`
                     t_arg = temp508 ).
    cl_abap_unit_assert=>assert_equals( exp = `Check (1)` act = lo_fresh->model( `/MV_PROBLEM_TEXT` ) ).
    DATA temp510 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp510 ?= lo_fresh->app( ).
    lo_app = temp510.
    FIELD-SYMBOLS <temp511> LIKE LINE OF lo_app->mt_problem.
    DATA temp512 LIKE sy-tabix.
    temp512 = sy-tabix.
    READ TABLE lo_app->mt_problem WITH KEY info = `Adobe form` ASSIGNING <temp511>.
    sy-tabix = temp512.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Calc: its script is not taken over`
                                        act = <temp511>-text ).
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( lo_app->form( )-t_element ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( lo_fresh->messages( ) ) ).
    " the same draft a second time is what is on screen already
    DATA temp513 TYPE string_table.
    CLEAR temp513.
    INSERT lv_draft INTO TABLE temp513.
    lo_fresh->event( val   = `DRAFT`
                     t_arg = temp513 ).
    cl_abap_unit_assert=>assert_initial( lo_fresh->messages( ) ).
    " and the notes stay in the draft while the form is that form
    lo_fresh->event( `ADD_TEXT` ).
    DATA temp515 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp515 ?= lo_fresh->app( ).
    lo_app = temp515.
    DATA temp139 TYPE xsdboolean.
    temp139 = boolc( lo_app->ms_draft-value CS `" Adobe form: Calc: its script is not taken over` ).
    cl_abap_unit_assert=>assert_true( temp139 ).
    DATA temp516 TYPE string_table.
    CLEAR temp516.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery INTO TABLE temp516.
    lo_fresh->event( val   = `SAMPLE`
                     t_arg = temp516 ).
    DATA temp518 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp518 ?= lo_fresh->app( ).
    lo_app = temp518.
    DATA temp140 TYPE xsdboolean.
    temp140 = boolc( lo_app->ms_draft-value CS `" Adobe form: ` ).
    cl_abap_unit_assert=>assert_false( temp140 ).
  ENDMETHOD.

  METHOD adobe_form_with_its_types.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    " the interface before the layout: it is kept, the dialog stays and
    " the form on screen too
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_interface( name = `TOTAL`
                                             type = `I` ) ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp141 TYPE xsdboolean.
    temp141 = boolc( mo_test->popup_xml( ) CS `xdp` ).
    cl_abap_unit_assert=>assert_true( temp141 ).
    cl_abap_unit_assert=>assert_equals( exp = `` act = mo_test->model( `/MV_PASTE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 11 act = lines( form( )-t_element ) ).

    " the layout: the class declares what the interface has with its type
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_adobe_form( ) ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp519 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp519 ?= mo_test->app( ).
    lo_app = temp519.
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( form( )-t_element ) ).
    DATA temp142 TYPE xsdboolean.
    temp142 = boolc( lo_app->mv_definition CS `DATA total TYPE i.` ).
    cl_abap_unit_assert=>assert_true( temp142 ).
    cl_abap_unit_assert=>assert_initial( zabapdoc_cl_adoc_pdf_source=>check( lo_app->mv_definition ) ).
    cl_abap_unit_assert=>assert_initial( lo_app->mv_unknown_all ).
    cl_abap_unit_assert=>assert_equals( exp = `Check (1)` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).

    " a class that is imported is another form: an interface after it
    " waits for a layout again
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = a_class( ) ).
    mo_test->event( `PASTE_OPEN` ).
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_interface( name = `TOTAL`
                                             type = `I` ) ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = `ZCL_NOT_HERE` act = form( )-data_class ).
  ENDMETHOD.

  METHOD adobe_form_types_unknown.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_note TYPE i.
    " the interface after the layout: the form is made again. A type no
    " system has declares nothing the form could name - the class declares
    " texts then, as without an interface, and Check says so
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_adobe_form( ) ).
    mo_test->event( `PASTE_OPEN` ).
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = an_interface( name = `HEAD`
                                             type = `ZZZ_PDF_NO_SUCH_TYPE` ) ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp520 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp520 ?= mo_test->app( ).
    lo_app = temp520.
    DATA temp143 TYPE xsdboolean.
    temp143 = boolc( lo_app->mv_definition CS `zzz_pdf_no_such_type` ).
    cl_abap_unit_assert=>assert_false( temp143 ).
    cl_abap_unit_assert=>assert_initial( lo_app->mv_unknown_all ).
    DATA temp144 TYPE xsdboolean.
    temp144 = boolc( field_index( path = `HEAD-NAME1`
kind = zabapdoc_cl_adoc_pdf_form=>cs_field_kind-value ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp144 ).
    cl_abap_unit_assert=>assert_equals( exp = `Check (2)` act = mo_test->model( `/MV_PROBLEM_TEXT` ) ).
    DATA temp521 LIKE sy-subrc.
    READ TABLE lo_app->mt_problem WITH KEY text = `The types of the interface are not all known here (HEAD TYPE zzz_pdf_no_such_type) - the class declares texts for what the form names` TRANSPORTING NO FIELDS.
    IF sy-subrc = 0.
      temp521 = sy-tabix.
    ELSE.
      temp521 = 0.
    ENDIF.
    lv_note = temp521.
    DATA temp145 TYPE xsdboolean.
    temp145 = boolc( lv_note > 0 ).
    cl_abap_unit_assert=>assert_true( temp145 ).
  ENDMETHOD.

  METHOD a_class.
    result =
      |CLASS zcl_not_here DEFINITION PUBLIC FINAL CREATE PUBLIC.\n\n  PUBLIC SECTION.\n\n| &&
      |    INTERFACES zmy_if_pdf_data.\n\n| &&
      |    TYPES:\n      BEGIN OF ty_s_item,\n        posnr TYPE i,\n        arktx TYPE string,\n      END OF ty_s_item.\n| &&
      |    TYPES ty_t_item TYPE STANDARD TABLE OF ty_s_item WITH EMPTY KEY.\n\n| &&
      |    DATA vbeln   TYPE string.\n    DATA t_items TYPE ty_t_item.\n\n| &&
      |    METHODS read.\n\nENDCLASS.\n\n| &&
      |CLASS zcl_not_here IMPLEMENTATION.\n\n  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.\n\n| &&
      |  METHOD zmy_if_pdf_data~get.\n\n| &&
      |    result = `<form version="1"><FORMAT>A5</FORMAT><T_ELEMENT><item><TYPE>TEXT</TYPE><TEXT>No. \{VBELN\}</TEXT>` &&\n| &&
      |             `</item></T_ELEMENT></form>`.\n\n  ENDMETHOD.\n\nENDCLASS.\n|.
  ENDMETHOD.

  METHOD class_in_class_out.
    DATA lv_definition TYPE string.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code LIKE lo_app->mv_code.
    DATA ls_read TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a class the system does not have is pasted: its name, its form, and
    " its fields from its declarations - without a word of complaint
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = a_class( ) ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_not_here` act = mo_test->model( `/MV_TITLE` ) ).
    " its definition is the model in the editor - without the implementation
    DATA temp522 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp522 ?= mo_test->app( ).
    lv_definition = temp522->mv_definition.
    cl_abap_unit_assert=>assert_equals( exp = zabapdoc_cl_adoc_pdf_source=>definition( a_class( ) ) act = lv_definition ).
    DATA temp146 TYPE xsdboolean.
    temp146 = boolc( lv_definition CS `IMPLEMENTATION` ).
    cl_abap_unit_assert=>assert_false( temp146 ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = ls_form-format ).
    FIELD-SYMBOLS <temp523> LIKE LINE OF ls_form-t_element.
    DATA temp524 LIKE sy-tabix.
    temp524 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp523>.
    sy-tabix = temp524.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `No. {VBELN}` act = <temp523>-text ).
    DATA temp147 TYPE xsdboolean.
    temp147 = boolc( field_index( path = `VBELN` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp147 ).
    DATA temp148 TYPE xsdboolean.
    temp148 = boolc( field_index( path = `T_ITEMS` kind = `TABLE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp148 ).
    DATA temp149 TYPE xsdboolean.
    temp149 = boolc( field_index( path = `ARKTX` kind = `COLUMN` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp149 ).
    " nothing can be created of it: the printout shows the placeholders
    DATA temp525 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp525 ?= mo_test->app( ).
    DATA temp150 TYPE xsdboolean.
    temp150 = boolc( temp525->mv_preview CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true(
        temp150 ).

    " the form is changed - a field of the class into the text - and Code
    " hands the class back: all of it, with the form of now in its get( )
    DATA temp526 TYPE string_table.
    CLEAR temp526.
    INSERT `0` INTO TABLE temp526.
    mo_test->event( val   = `SELECT`
                    t_arg = temp526 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Delivery {VBELN}` ).
    mo_test->event( `CODE` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    DATA temp528 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp528 ?= mo_test->app( ).
    lo_app = temp528.
    lv_code = lo_app->mv_code.
    DATA temp151 TYPE xsdboolean.
    temp151 = boolc( lv_code CS `CLASS zcl_not_here DEFINITION PUBLIC FINAL CREATE PUBLIC.` ).
    cl_abap_unit_assert=>assert_true( temp151 ).
    DATA temp152 TYPE xsdboolean.
    temp152 = boolc( lv_code CS `    DATA t_items TYPE ty_t_item.` ).
    cl_abap_unit_assert=>assert_true( temp152 ).
    DATA temp153 TYPE xsdboolean.
    temp153 = boolc( lv_code CS |  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.| ).
    cl_abap_unit_assert=>assert_true( temp153 ).
    " the method of the class's own interface, once
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `METHOD zmy_if_pdf_data~get.` ) ).
    DATA temp154 TYPE xsdboolean.
    temp154 = boolc( lv_code CS `No. {VBELN}` ).
    cl_abap_unit_assert=>assert_false( temp154 ).
    ls_read = zabapdoc_cl_adoc_pdf_form=>parse( zabapdoc_cl_adoc_pdf_source=>form_text( lv_code ) ).
    ls_form = lo_app->form( ).
    FIELD-SYMBOLS <temp529> LIKE LINE OF ls_read-t_element.
    DATA temp530 LIKE sy-tabix.
    temp530 = sy-tabix.
    READ TABLE ls_read-t_element INDEX 1 ASSIGNING <temp529>.
    sy-tabix = temp530.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Delivery {VBELN}` act = <temp529>-text ).
    cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element act = ls_read-t_element ).
    " the call of this class
    DATA temp155 TYPE xsdboolean.
    temp155 = boolc( lo_app->mv_call CS |DATA(lo_form) = NEW zcl_not_here( ).\n| ).
    cl_abap_unit_assert=>assert_true( temp155 ).

    " what comes out goes in again
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_code ).
    mo_test->event( `PASTE_OPEN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp531> LIKE LINE OF ls_form-t_element.
    DATA temp532 LIKE sy-tabix.
    temp532 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp531>.
    sy-tabix = temp532.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Delivery {VBELN}` act = <temp531>-text ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD class_without_a_form.
    " a class that is nothing but its attributes yet: an empty form to
    " start on, its fields to click, and a class with a get( ) at the end
    DATA lv_class TYPE string.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lt_field TYPE /z2ui5/cl_pdf_editor=>ty_t_field.
    DATA lv_code TYPE string.
    DATA ls_read TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    lv_class = |class zcl_new_form definition public.\n  public section.\n| &&
                     |    interfaces zmy_if_pdf_data.\n    data name type string.\nendclass.\n|.
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_class ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_initial( ls_form-t_element ).
    cl_abap_unit_assert=>assert_equals( exp = `A4` act = ls_form-format ).
    DATA temp533 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp533 ?= mo_test->app( ).
    lt_field = temp533->mt_field.
    FIELD-SYMBOLS <temp534> LIKE LINE OF lt_field.
    DATA temp535 LIKE sy-tabix.
    temp535 = sy-tabix.
    READ TABLE lt_field INDEX 1 ASSIGNING <temp534>.
    sy-tabix = temp535.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `NAME` act = <temp534>-path ).

    mo_test->event( `ADD_TEXT` ).
    DATA temp536 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp536 ?= mo_test->app( ).
    lv_code = temp536->code( ).
    DATA temp156 TYPE xsdboolean.
    temp156 = boolc( lv_code CS |endclass.\n\nCLASS zcl_new_form IMPLEMENTATION.\n\n  METHOD zmy_if_pdf_data~get.| ).
    cl_abap_unit_assert=>assert_true( temp156 ).
    ls_read = zabapdoc_cl_adoc_pdf_form=>parse( zabapdoc_cl_adoc_pdf_source=>form_text( lv_code ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_read-t_element ) ).
  ENDMETHOD.

  METHOD class_for_a_form_alone.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code LIKE lo_app->mv_code.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " no class in the editor: Export makes one whose attributes are the
    " fields the form names - and Import reads it back with those fields
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = `` ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Order {ORDER_ID} for {CUSTOMER-NAME}` ).
    mo_test->event( `CODE` ).
    DATA temp537 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp537 ?= mo_test->app( ).
    lo_app = temp537.
    lv_code = lo_app->mv_code.
    cl_abap_unit_assert=>assert_equals( exp = 0
                                        act = find( val = lv_code
                                                    sub = `CLASS zcl_my_form DEFINITION` ) ).
    DATA temp157 TYPE xsdboolean.
    temp157 = boolc( lv_code CS |    DATA order_id TYPE string.\n| ).
    cl_abap_unit_assert=>assert_true( temp157 ).
    DATA temp158 TYPE xsdboolean.
    temp158 = boolc( lv_code CS |    DATA customer TYPE ty_s_customer.\n| ).
    cl_abap_unit_assert=>assert_true( temp158 ).
    DATA temp159 TYPE xsdboolean.
    temp159 = boolc( lo_app->mv_call CS |lo_form->customer-name = `...`.\n| ).
    cl_abap_unit_assert=>assert_true( temp159 ).
    DATA temp160 TYPE xsdboolean.
    temp160 = boolc( mo_test->popup_xml( ) CS `There is no class in the editor` ).
    cl_abap_unit_assert=>assert_true( temp160 ).

    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = lv_code ).
    mo_test->event( `PASTE_OPEN` ).
    " the form on screen has changes: the import asks first
    mo_test->event( `CONFIRM_OK` ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_my_form` act = mo_test->model( `/MV_TITLE` ) ).
    DATA temp161 TYPE xsdboolean.
    temp161 = boolc( field_index( path = `ORDER_ID` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp161 ).
    DATA temp162 TYPE xsdboolean.
    temp162 = boolc( field_index( path = `CUSTOMER-NAME` kind = `VALUE` ) > 0 ).
    cl_abap_unit_assert=>assert_true( temp162 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp538> LIKE LINE OF ls_form-t_element.
    DATA temp539 LIKE sy-tabix.
    temp539 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp538>.
    sy-tabix = temp539.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Order {ORDER_ID} for {CUSTOMER-NAME}` act = <temp538>-text ).
  ENDMETHOD.

  METHOD every_sample_opens.
    " each sample of the menu: its class into the editor, its form on
    " screen, a printout, and a class to export that reads as the form
    DATA ls_sample TYPE /z2ui5/cl_pdf_samples=>ty_s_sample.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_sample_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lv_view TYPE string.
    DATA ls_read TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA temp540 TYPE /z2ui5/cl_pdf_samples=>ty_t_sample.
    temp540 = /z2ui5/cl_pdf_samples=>list( ).
    LOOP AT temp540 INTO ls_sample.
      DATA temp541 TYPE string_table.
      CLEAR temp541.
      INSERT ls_sample-id INTO TABLE temp541.
      mo_test->event( val   = `SAMPLE`
                      t_arg = temp541 ).
      cl_abap_unit_assert=>assert_initial( act = mo_test->messages( )
                                           msg = ls_sample-id ).
      DATA temp543 TYPE REF TO /z2ui5/cl_pdf_editor.
      temp543 ?= mo_test->app( ).
      lo_app = temp543.
      cl_abap_unit_assert=>assert_equals( exp = /z2ui5/cl_pdf_samples=>definition( ls_sample-id )
                                          act = lo_app->mv_definition
                                          msg = ls_sample-id ).
      ls_form = lo_app->form( ).
      ls_sample_form = /z2ui5/cl_pdf_samples=>form( ls_sample-id ).
      cl_abap_unit_assert=>assert_equals( exp = ls_sample_form-t_element
                                          act = ls_form-t_element
                                          msg = ls_sample-id ).
      cl_abap_unit_assert=>assert_not_initial( act = lo_app->mt_field
                                               msg = ls_sample-id ).
      DATA temp163 TYPE xsdboolean.
      temp163 = boolc( lo_app->mv_preview CS `data:application/pdf;base64,` ).
      cl_abap_unit_assert=>assert_true( act = temp163
                                        msg = ls_sample-id ).
      " a drawn form is on the canvas, one that flows shows its printout
      lv_view = mo_test->view_xml( ).
      DATA temp164 TYPE xsdboolean.
      temp164 = boolc( lv_view CS `<z2ui5_cci:PdfDesigner` ).
      cl_abap_unit_assert=>assert_equals( exp = ls_sample_form-absolute
                                          act = temp164
                                          msg = ls_sample-id ).
      ls_read = zabapdoc_cl_adoc_pdf_form=>parse( zabapdoc_cl_adoc_pdf_source=>form_text( lo_app->code( ) ) ).
      cl_abap_unit_assert=>assert_equals( exp = ls_form-t_element
                                          act = ls_read-t_element
                                          msg = ls_sample-id ).
    ENDLOOP.
  ENDMETHOD.

  METHOD export_warns_of_interface.
    " a class that does not name the interface of a form would not compile
    " with a get( ) of it: Export says so
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_popup TYPE string.
    DATA temp544 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp544 ?= mo_test->app( ).
    lo_app = temp544.
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lo_app->mv_definition
                                        sub  = |    INTERFACES zabapdoc_if_adoc_pdf_data.\n|
                                        with = `` ) ).
    mo_test->event( `CODE` ).
    lv_popup = mo_test->popup_xml( ).
    DATA temp165 TYPE xsdboolean.
    temp165 = boolc( lv_popup CS `type="Warning"` ).
    cl_abap_unit_assert=>assert_true( temp165 ).
    DATA temp166 TYPE xsdboolean.
    temp166 = boolc( lv_popup CS `INTERFACES zabapdoc_if_adoc_pdf_data.` ).
    cl_abap_unit_assert=>assert_true( temp166 ).
  ENDMETHOD.

  METHOD import_keeps_other_methods.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code TYPE string.
    " the implementation of an imported class is not on screen, and comes
    " back with the export: its other methods, around the new form - also
    " after the definition was changed in the editor
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = a_class( ) ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp545 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp545 ?= mo_test->app( ).
    lo_app = temp545.
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lo_app->mv_definition
                                        sub  = |    DATA vbeln   TYPE string.\n|
                                        with = |    DATA vbeln   TYPE string.\n    DATA added   TYPE i.\n| ) ).
    mo_test->event( `MODEL` ).
    DATA temp546 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp546 ?= mo_test->app( ).
    lo_app = temp546.
    lv_code = lo_app->code( ).
    DATA temp167 TYPE xsdboolean.
    temp167 = boolc( lv_code CS |    DATA added   TYPE i.\n| ).
    cl_abap_unit_assert=>assert_true( temp167 ).
    DATA temp168 TYPE xsdboolean.
    temp168 = boolc( lv_code CS |  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.| ).
    cl_abap_unit_assert=>assert_true( temp168 ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `CLASS zcl_not_here IMPLEMENTATION.` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = `METHOD zmy_if_pdf_data~get.` ) ).
    DATA temp169 TYPE xsdboolean.
    temp169 = boolc( lo_app->call( ) CS |lo_form->added = 1.\n| ).
    cl_abap_unit_assert=>assert_true( temp169 ).

    " a sample afterwards is a class of its own: nothing of the import is left
    DATA temp547 TYPE string_table.
    CLEAR temp547.
    INSERT `LETTER` INTO TABLE temp547.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp547 ).
    DATA temp549 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp549 ?= mo_test->app( ).
    lv_code = temp549->code( ).
    DATA temp170 TYPE xsdboolean.
    temp170 = boolc( lv_code CS `METHOD read.` ).
    cl_abap_unit_assert=>assert_false( temp170 ).
    DATA temp171 TYPE xsdboolean.
    temp171 = boolc( lv_code CS `CLASS zcl_letter IMPLEMENTATION.` ).
    cl_abap_unit_assert=>assert_true( temp171 ).
  ENDMETHOD.


  METHOD barcode_and_image.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " the two kinds of element a warehouse document needs
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_BARCODE` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp550> LIKE LINE OF ls_form-t_element.
    DATA temp551 LIKE sy-tabix.
    temp551 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp550>.
    sy-tabix = temp551.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `BARCODE` act = <temp550>-type ).
    " the first value of the class is what it encodes
    FIELD-SYMBOLS <temp552> LIKE LINE OF ls_form-t_element.
    DATA temp553 LIKE sy-tabix.
    temp553 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp552>.
    sy-tabix = temp553.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `{VBELN}` act = <temp552>-text ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/BARCODE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/HEIGHT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://bar-code` act = mo_test->model( `/MT_LIST/0/ICON` ) ).

    mo_test->event( `ADD_IMAGE` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp554> LIKE LINE OF ls_form-t_element.
    DATA temp555 LIKE sy-tabix.
    temp555 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp554>.
    sy-tabix = temp555.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `IMAGE` act = <temp554>-type ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/IMAGE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/BYTES` ) ).
    " the view has the picker of a file
    DATA temp172 TYPE xsdboolean.
    temp172 = boolc( mo_test->view_xml( ) CS `<z2ui5:FileUploader` ).
    cl_abap_unit_assert=>assert_true( temp172 ).
    " and the form prints: an image without bytes is left out
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    DATA temp173 TYPE xsdboolean.
    temp173 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp173 ).
  ENDMETHOD.

  METHOD image_upload.
    " a PNG picked in the browser: its bytes into the form, a size that
    " keeps its proportions
    DATA lv_logo TYPE xstring.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_image TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    lv_logo = /z2ui5/cl_pdf_samples=>logo( ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_IMAGE` ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = |data:image/png;base64,{ zabapdoc_cl_adoc_pdf_context=>conv_encode_x_base64( lv_logo ) }| ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `logo.png` ).
    mo_test->event( `IMAGE_UPLOAD` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp556> LIKE LINE OF ls_form-t_element.
    DATA temp557 LIKE sy-tabix.
    temp557 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp556>.
    sy-tabix = temp557.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_image = <temp556>.
    cl_abap_unit_assert=>assert_equals( exp = lv_logo act = ls_image-image ).
    cl_abap_unit_assert=>assert_equals( exp = `logo.png` act = ls_image-name ).
    " 160 pixels at 96 per inch
    cl_abap_unit_assert=>assert_equals( exp = `42.33` act = |{ ls_image-w }| ).
    cl_abap_unit_assert=>assert_equals( exp = ls_image-w act = ls_image-h ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/BYTES` ) ).
    DATA temp174 TYPE xsdboolean.
    temp174 = boolc( mo_test->model( `/MS_EDIT/IMAGE_INFO` ) CS `PNG, 160 x 160 pixels` ).
    cl_abap_unit_assert=>assert_true( temp174 ).

    mo_test->event( `IMAGE_CLEAR` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp558> LIKE LINE OF ls_form-t_element.
    DATA temp559 LIKE sy-tabix.
    temp559 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp558>.
    sy-tabix = temp559.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_initial( <temp558>-image ).
  ENDMETHOD.

  METHOD image_upload_svg.
    DATA lv_svg TYPE xstring.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_image TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    DATA lv_row TYPE i.
    " an SVG file is an image as well: drawn as what it is, and the canvas
    " is told its type
    lv_svg = zabapdoc_cl_adoc_pdf_context=>conv_get_xstring_by_string(
                 `<svg xmlns="http://www.w3.org/2000/svg" width="96" height="48"><rect width="96" height="48" fill="#f00"/>` &&
                 `<rect width="9" height="9" fill="url(#g)"/></svg>` ).
    DATA temp560 TYPE string_table.
    CLEAR temp560.
    INSERT /z2ui5/cl_pdf_samples=>cs_id-delivery_canvas INTO TABLE temp560.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp560 ).
    mo_test->event( `ADD_IMAGE` ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = |data:image/svg+xml;base64,{ zabapdoc_cl_adoc_pdf_context=>conv_encode_x_base64( lv_svg ) }| ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `logo.svg` ).
    mo_test->event( `IMAGE_UPLOAD` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-absolute ).
    LOOP AT ls_form-t_element INTO ls_image WHERE name = `logo.svg`.
      lv_row = sy-tabix.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = lv_svg act = ls_image-image ).
    " 96 units at 96 per inch, as high as its proportions make it
    cl_abap_unit_assert=>assert_equals( exp = `25.40` act = |{ ls_image-w }| ).
    cl_abap_unit_assert=>assert_equals( exp = `12.70` act = |{ ls_image-h }| ).
    cl_abap_unit_assert=>assert_equals( exp = `SVG, 96 x 48, 154 bytes in the form - not printed of it: gradient`
                                        act = mo_test->model( `/MS_EDIT/IMAGE_INFO` ) ).
    DATA temp175 TYPE xsdboolean.
    temp175 = boolc( mo_test->model( |/MT_DESIGN/{ lv_row - 1 }/IMAGE| ) CS `data:image/svg+xml;base64,PHN2Zy` ).
    cl_abap_unit_assert=>assert_true( temp175 ).
    " and it prints
    mo_test->set_model( path = `/MV_VIEW`
                        val  = `PDF` ).
    mo_test->event( `VIEW` ).
    DATA temp176 TYPE xsdboolean.
    temp176 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `src="data:application/pdf;base64,JVBERi0x` ).
    cl_abap_unit_assert=>assert_true( temp176 ).
  ENDMETHOD.

  METHOD check_of_turned_and_image.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    " a ticket of 80 x 62 mm: a text turned by 90 degrees runs up the page
    " from its corner - its width is not across, and Check does not say it
    " stands outside. An image whose bytes are in a structure of the data
    " is declared with the class the import writes
    mo_test->event( `PASTE` ).
    mo_test->set_model(
        path = `/MV_PASTE`
        val  = `<template xmlns="http://www.xfa.org/schema/xfa-template/3.3/"><subform name="form1" layout="tb">` &&
               `<pageSet><pageArea name="Page1"><contentArea x="0mm" y="0mm" w="80mm" h="62mm"/>` &&
               `<medium short="62mm" long="80mm" orientation="landscape"/></pageArea></pageSet>` &&
               `<subform name="Body" w="80mm" h="62mm">` &&
               `<draw name="Up" x="70mm" y="50mm" w="40mm" h="5mm" rotate="90"><value><text>Admit one</text></value></draw>` &&
               `<draw name="Wide" x="50mm" y="10mm" w="40mm" h="5mm"><value><text>Too wide</text></value></draw>` &&
               `<field name="Logo" x="5mm" y="5mm" w="20mm" h="10mm"><ui><imageEdit/></ui>` &&
               `<bind match="dataRef" ref="$.TICKET.MOVIE.LOGO"/></field>` &&
               `</subform></subform></template>` ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp562 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp562 ?= mo_test->app( ).
    lo_app = temp562.
    cl_abap_unit_assert=>assert_equals( exp = `80x62` act = form( )-format ).
    DATA temp177 TYPE xsdboolean.
    DATA temp12 LIKE sy-subrc.
    READ TABLE lo_app->mt_problem WITH KEY info = `Up` TRANSPORTING NO FIELDS.
    temp12 = sy-subrc.
    temp177 = boolc( temp12 = 0 ).
    cl_abap_unit_assert=>assert_false( temp177 ).
    DATA temp178 TYPE xsdboolean.
    DATA temp13 LIKE sy-subrc.
    READ TABLE lo_app->mt_problem WITH KEY text = `Stands outside the page of 80.00 x 62.00 mm` info = `Wide` TRANSPORTING NO FIELDS.
    temp13 = sy-subrc.
    temp178 = boolc( temp13 = 0 ).
    cl_abap_unit_assert=>assert_true( temp178 ).
    DATA temp179 TYPE xsdboolean.
    temp179 = boolc( lo_app->mv_definition CS `logo TYPE xstring` ).
    cl_abap_unit_assert=>assert_true( temp179 ).
    cl_abap_unit_assert=>assert_initial( lo_app->mv_unknown_all ).

    " without the field, Check names the image as what it is
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lo_app->mv_definition
                                        sub  = `logo TYPE xstring`
                                        with = `logo_gone TYPE xstring` ) ).
    mo_test->event( `MODEL` ).
    DATA temp563 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp563 ?= mo_test->app( ).
    lo_app = temp563.
    DATA temp180 TYPE xsdboolean.
    DATA temp14 LIKE sy-subrc.
    READ TABLE lo_app->mt_problem WITH KEY text = `TICKET-MOVIE-LOGO is no field of the class that holds the bytes of an image` TRANSPORTING NO FIELDS.
    temp14 = sy-subrc.
    temp180 = boolc( temp14 = 0 ).
    cl_abap_unit_assert=>assert_true( temp180 ).
  ENDMETHOD.

  METHOD image_upload_refused.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a file that is no image: the user is told, the element stays as it was
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_IMAGE` ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = `data:image/gif;base64,R0lGODlhAQABAAAAACw=` ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `anim.gif` ).
    mo_test->event( `IMAGE_UPLOAD` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp564> LIKE LINE OF ls_form-t_element.
    DATA temp565 LIKE sy-tabix.
    temp565 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp564>.
    sy-tabix = temp565.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_initial( <temp564>-image ).
    DATA temp181 TYPE xsdboolean.
    temp181 = boolc( mo_test->response( ) CS `anim.gif` ).
    cl_abap_unit_assert=>assert_true( temp181 ).
  ENDMETHOD.

  METHOD unknown_placeholder.
    " a name the class does not have is marked in the list, in the
    " properties and in the export - and still prints as it is written
    DATA lv_index TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_element LIKE LINE OF ls_form-t_element.
    lv_index = 0.
    ls_form = form( ).
    LOOP AT ls_form-t_element INTO ls_element.
      IF ls_element-name = `Headline`.
        lv_index = sy-tabix - 1.
      ENDIF.
    ENDLOOP.
    DATA temp566 TYPE string_table.
    CLEAR temp566.
    DATA temp66 LIKE LINE OF temp566.
    temp66 = |{ lv_index }|.
    INSERT temp66 INTO TABLE temp566.
    mo_test->event( val   = `SELECT`
                    t_arg = temp566 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Delivery note {VBELNX}` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Warning` act = mo_test->model( |/MT_LIST/{ lv_index }/STATE| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `VBELNX` act = mo_test->model( |/MT_LIST/{ lv_index }/STATUS| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    DATA temp182 TYPE xsdboolean.
    temp182 = boolc( mo_test->model( `/MV_UNKNOWN` ) CS `VBELNX` ).
    cl_abap_unit_assert=>assert_true( temp182 ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/0/STATE` ) ).
    mo_test->event( `CODE` ).
    DATA temp183 TYPE xsdboolean.
    temp183 = boolc( mo_test->model( `/MV_UNKNOWN_ALL` ) CS `{VBELNX}` ).
    cl_abap_unit_assert=>assert_true( temp183 ).
  ENDMETHOD.

  METHOD flow_to_canvas_places.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_headline TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    DATA ls_table TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    " the flow sample on the canvas: every element where the flow put it,
    " the spaces gone - the headline below the address window, the table
    " below the headline
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 0 act = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-spacer ) ).
    FIELD-SYMBOLS <temp568> LIKE LINE OF ls_form-t_element.
    DATA temp569 LIKE sy-tabix.
    temp569 = sy-tabix.
    READ TABLE ls_form-t_element WITH KEY name = `Headline` ASSIGNING <temp568>.
    sy-tabix = temp569.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_headline = <temp568>.
    FIELD-SYMBOLS <temp570> LIKE LINE OF ls_form-t_element.
    DATA temp571 LIKE sy-tabix.
    temp571 = sy-tabix.
    READ TABLE ls_form-t_element INDEX first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ) ASSIGNING <temp570>.
    sy-tabix = temp571.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_table = <temp570>.
    DATA temp184 TYPE xsdboolean.
    temp184 = boolc( ls_headline-y > 85 ).
    cl_abap_unit_assert=>assert_true( temp184 ).
    DATA temp185 TYPE xsdboolean.
    temp185 = boolc( ls_table-y > ls_headline-y + ls_headline-h ).
    cl_abap_unit_assert=>assert_true( temp185 ).
    cl_abap_unit_assert=>assert_equals( exp = 170 act = ls_table-w ).
    " and back: the flow follows the page from the top
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_false ).
    mo_test->event( `LAYOUT` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_false( ls_form-absolute ).
  ENDMETHOD.

  METHOD definition_is_checked.
    " a definition that is not closed is said so above the code
    DATA lv_definition TYPE string.
    DATA temp572 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp572 ?= mo_test->app( ).
    lv_definition = temp572->mv_definition.
    mo_test->set_model( path = `/MV_TAB`
                        val  = `CLASS` ).
    mo_test->event( `TAB` ).
    DATA temp186 TYPE xsdboolean.
    temp186 = boolc( mo_test->view_xml( ) CS `type="Error"` ).
    cl_abap_unit_assert=>assert_false( temp186 ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lv_definition
                                        sub  = `ENDCLASS.`
                                        with = `` ) ).
    mo_test->event( `MODEL` ).
    " the strip is drawn again with the view, as an error
    DATA temp187 TYPE xsdboolean.
    temp187 = boolc( mo_test->view_xml( ) CS `ENDCLASS. is missing` ).
    cl_abap_unit_assert=>assert_true( temp187 ).
    DATA temp188 TYPE xsdboolean.
    temp188 = boolc( mo_test->view_xml( ) CS `type="Error"` ).
    cl_abap_unit_assert=>assert_true( temp188 ).
  ENDMETHOD.

  METHOD export_for_702.
    DATA lv_call TYPE string.
    " the call for a release before 7.40: no NEW, no VALUE, a work area
    mo_test->event( `CODE` ).
    DATA temp573 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp573 ?= mo_test->app( ).
    lv_call = temp573->mv_call_classic.
    DATA temp189 TYPE xsdboolean.
    temp189 = boolc( lv_call CS `CREATE OBJECT lo_form.` ).
    cl_abap_unit_assert=>assert_true( temp189 ).
    DATA temp190 TYPE xsdboolean.
    temp190 = boolc( lv_call CS `DATA ls_t_items LIKE LINE OF lo_form->t_items.` ).
    cl_abap_unit_assert=>assert_true( temp190 ).
    DATA temp191 TYPE xsdboolean.
    temp191 = boolc( lv_call CS `APPEND ls_t_items TO lo_form->t_items.` ).
    cl_abap_unit_assert=>assert_true( temp191 ).
    DATA temp192 TYPE xsdboolean.
    temp192 = boolc( lv_call CS `NEW ` ).
    cl_abap_unit_assert=>assert_false( temp192 ).
    DATA temp193 TYPE xsdboolean.
    temp193 = boolc( lv_call CS `VALUE #` ).
    cl_abap_unit_assert=>assert_false( temp193 ).
    DATA temp194 TYPE xsdboolean.
    temp194 = boolc( lv_call CS `DATA(` ).
    cl_abap_unit_assert=>assert_false( temp194 ).
    DATA temp195 TYPE xsdboolean.
    temp195 = boolc( mo_test->popup_xml( ) CS `CALL_COPY_CLASSIC` ).
    cl_abap_unit_assert=>assert_true( temp195 ).
    mo_test->event( `CALL_COPY_CLASSIC` ).
    DATA temp196 TYPE xsdboolean.
    temp196 = boolc( mo_test->response( ) CS `CREATE OBJECT lo_form` ).
    cl_abap_unit_assert=>assert_true( temp196 ).
  ENDMETHOD.

  METHOD draft_is_stored.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lo_fresh TYPE REF TO /z2ui5/cl_ui5_test.
    " after a change the class goes into the storage of the browser
    mo_test->event( `ADD_TEXT` ).
    DATA temp197 TYPE xsdboolean.
    temp197 = boolc( mo_test->response( ) CS `STORE_DATA` ).
    cl_abap_unit_assert=>assert_true( temp197 ).
    DATA temp574 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp574 ?= mo_test->app( ).
    lo_app = temp574.
    cl_abap_unit_assert=>assert_equals( exp = lo_app->code( ) act = lo_app->ms_draft-value ).
    cl_abap_unit_assert=>assert_equals( exp = `local` act = lo_app->ms_draft-type ).
    " the first view reads the draft, a view drawn again does not
    DATA temp575 TYPE REF TO /z2ui5/cl_pdf_editor.
    CREATE OBJECT temp575 TYPE /z2ui5/cl_pdf_editor.
    lo_fresh = /z2ui5/cl_ui5_test=>start( temp575 ).
    DATA temp198 TYPE xsdboolean.
    temp198 = boolc( lo_fresh->view_xml( ) CS `<z2ui5:Storage` ).
    cl_abap_unit_assert=>assert_true( temp198 ).
    DATA temp199 TYPE xsdboolean.
    temp199 = boolc( mo_test->view_xml( ) CS `<z2ui5:Storage` ).
    cl_abap_unit_assert=>assert_false( temp199 ).
  ENDMETHOD.

  METHOD draft_comes_back.
    " the storage hands the class of the last session over: it is opened
    DATA temp576 TYPE string_table.
    CLEAR temp576.
    INSERT a_class( ) INTO TABLE temp576.
    mo_test->event( val   = `DRAFT`
                    t_arg = temp576 ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_not_here` act = mo_test->model( `/MV_TITLE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    " what is no form changes nothing
    DATA temp578 TYPE string_table.
    CLEAR temp578.
    INSERT `no class at all` INTO TABLE temp578.
    mo_test->event( val   = `DRAFT`
                    t_arg = temp578 ).
    cl_abap_unit_assert=>assert_equals( exp = `PDF Form Editor: zcl_not_here` act = mo_test->model( `/MV_TITLE` ) ).
  ENDMETHOD.

  METHOD text_conditions_and_more.
    " a text printed only with a field filled, with markup, a bookmark
    DATA lv_text TYPE i.
    DATA ls_now1 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_element TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp580 TYPE string_table.
    CLEAR temp580.
    DATA temp67 LIKE LINE OF temp580.
    temp67 = |{ lv_text - 1 }|.
    INSERT temp67 INTO TABLE temp580.
    mo_test->event( val   = `SELECT`
                    t_arg = temp580 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/CONDITION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/MARKUP` ) ).
    mo_test->set_model( path = `/MS_EDIT/CONDITION`
                        val  = ` VBELN ` ).
    mo_test->set_model( path = `/MS_EDIT/MARKUP`
                        val  = abap_true ).
    mo_test->set_model( path = `/MS_EDIT/BOOKMARK`
                        val  = 1 ).
    mo_test->set_model( path = `/MS_EDIT/ALIGN`
                        val  = `J` ).
    mo_test->event( `APPLY` ).
    ls_now1 = form( ).
    FIELD-SYMBOLS <temp582> LIKE LINE OF ls_now1-t_element.
    DATA temp583 LIKE sy-tabix.
    temp583 = sy-tabix.
    READ TABLE ls_now1-t_element INDEX lv_text ASSIGNING <temp582>.
    sy-tabix = temp583.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_element = <temp582>.
    cl_abap_unit_assert=>assert_equals( exp = `VBELN` act = ls_element-condition ).
    cl_abap_unit_assert=>assert_true( ls_element-markup ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = ls_element-bookmark ).
    cl_abap_unit_assert=>assert_equals( exp = `J` act = ls_element-align ).
    DATA temp200 TYPE xsdboolean.
    temp200 = boolc( mo_test->model( |/MT_LIST/{ lv_text - 1 }/INFO| ) CS `if VBELN` ).
    cl_abap_unit_assert=>assert_true( temp200 ).
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).

    " a field the class does not have is marked as the placeholders are
    mo_test->set_model( path = `/MS_EDIT/CONDITION`
                        val  = `!NOPE` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Warning` act = mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATE| ) ).
    DATA temp201 TYPE xsdboolean.
    temp201 = boolc( mo_test->model( |/MT_LIST/{ lv_text - 1 }/STATUS| ) CS `condition !NOPE` ).
    cl_abap_unit_assert=>assert_true( temp201 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD barcode_symbology.
    DATA ls_now2 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_now3 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_BARCODE` ).
    " Code 128 is what a barcode without a symbology is
    cl_abap_unit_assert=>assert_equals( exp = `CODE128` act = mo_test->model( `/MS_EDIT/SYMBOLOGY` ) ).
    mo_test->set_model( path = `/MS_EDIT/SYMBOLOGY`
                        val  = `QR` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `https://abap2ui5.github.io` ).
    mo_test->event( `APPLY` ).
    ls_now2 = form( ).
    FIELD-SYMBOLS <temp584> LIKE LINE OF ls_now2-t_element.
    DATA temp585 LIKE sy-tabix.
    temp585 = sy-tabix.
    READ TABLE ls_now2-t_element INDEX 1 ASSIGNING <temp584>.
    sy-tabix = temp585.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = <temp584>-symbology ).
    DATA temp202 TYPE xsdboolean.
    temp202 = boolc( mo_test->model( `/MT_LIST/0/INFO` ) CS `QR` ).
    cl_abap_unit_assert=>assert_true( temp202 ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    DATA temp203 TYPE xsdboolean.
    temp203 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp203 ).
    mo_test->set_model( path = `/MS_EDIT/SYMBOLOGY`
                        val  = `CODE128` ).
    mo_test->event( `APPLY` ).
    ls_now3 = form( ).
    FIELD-SYMBOLS <temp586> LIKE LINE OF ls_now3-t_element.
    DATA temp587 LIKE sy-tabix.
    temp587 = sy-tabix.
    READ TABLE ls_now3-t_element INDEX 1 ASSIGNING <temp586>.
    sy-tabix = temp587.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_initial( <temp586>-symbology ).
  ENDMETHOD.

  METHOD table_sums_and_lines.
    DATA lv_table TYPE i.
    DATA ls_now4 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_options TYPE zabapdoc_cl_adoc_pdf_layout=>ty_s_table_options.
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    DATA temp588 TYPE string_table.
    CLEAR temp588.
    DATA temp68 LIKE LINE OF temp588.
    temp68 = |{ lv_table - 1 }|.
    INSERT temp68 INTO TABLE temp588.
    mo_test->event( val   = `SELECT`
                    t_arg = temp588 ).
    cl_abap_unit_assert=>assert_equals( exp = `GRID` act = mo_test->model( `/MS_EDIT/BORDER` ) ).
    mo_test->set_model( path = `/MS_EDIT/SUM`
                        val  = `lfimg, lfimg posnr` ).
    mo_test->set_model( path = `/MS_EDIT/BORDER`
                        val  = `ROWS` ).
    mo_test->set_model( path = `/MS_EDIT/ZEBRA`
                        val  = `F2F2F2` ).
    mo_test->set_model( path = `/MS_EDIT/CARRY`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_now4 = form( ).
    FIELD-SYMBOLS <temp590> LIKE LINE OF ls_now4-t_element.
    DATA temp591 LIKE sy-tabix.
    temp591 = sy-tabix.
    READ TABLE ls_now4-t_element INDEX lv_table ASSIGNING <temp590>.
    sy-tabix = temp591.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_options = <temp590>-options.
    DATA temp592 TYPE string_table.
    CLEAR temp592.
    INSERT `LFIMG` INTO TABLE temp592.
    INSERT `POSNR` INTO TABLE temp592.
    cl_abap_unit_assert=>assert_equals( exp = temp592 act = ls_options-t_sum ).
    cl_abap_unit_assert=>assert_equals( exp = `ROWS` act = ls_options-border ).
    cl_abap_unit_assert=>assert_equals( exp = `F2F2F2` act = ls_options-zebra ).
    cl_abap_unit_assert=>assert_true( ls_options-carry ).
    cl_abap_unit_assert=>assert_equals( exp = `LFIMG, POSNR` act = mo_test->model( `/MS_EDIT/SUM` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
  ENDMETHOD.

  METHOD block_per_row.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a block element takes the first table of the class; a text in it
    " names the components of a row
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_REPEAT` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp594> LIKE LINE OF ls_form-t_element.
    DATA temp595 LIKE sy-tabix.
    temp595 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp594>.
    sy-tabix = temp595.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `REPEAT` act = <temp594>-type ).
    FIELD-SYMBOLS <temp596> LIKE LINE OF ls_form-t_element.
    DATA temp597 LIKE sy-tabix.
    temp597 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp596>.
    sy-tabix = temp597.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `T_ITEMS` act = <temp596>-source ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/ROWS` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/BLOCK` ) ).
    mo_test->event( `ADD_TEXT` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `{POSNR} {ARKTX}` ).
    FIELD-SYMBOLS <temp598> LIKE LINE OF ls_form-t_element.
    DATA temp599 LIKE sy-tabix.
    temp599 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp598>.
    sy-tabix = temp599.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = <temp598>-name ).
    mo_test->event( `APPLY` ).
    " the components of the row are no unknown names
    cl_abap_unit_assert=>assert_equals( exp = `None` act = mo_test->model( `/MT_LIST/1/STATE` ) ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    " a block nobody repeats is
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = `NOWHERE` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Warning` act = mo_test->model( `/MT_LIST/1/STATE` ) ).
  ENDMETHOD.

  METHOD header_footer_areas.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_read TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->set_model( path = `/MS_HEAD/HEADER_LEFT`
                        val  = `{NAME}` ).
    mo_test->set_model( path = `/MS_HEAD/FOOTER_RIGHT`
                        val  = `{page} / {pages}` ).
    mo_test->set_model( path = `/MS_HEAD/FIRST_PAGE`
                        val  = abap_true ).
    mo_test->set_model( path = `/MS_HEAD/FIRST_HEADER_CENTER`
                        val  = `Delivery` ).
    mo_test->set_model( path = `/MS_HEAD/SPACE_AFTER`
                        val  = `2` ).
    mo_test->set_model( path = `/MS_HEAD/KEEP_LINES`
                        val  = 2 ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = `{NAME}` act = ls_form-header_area-left ).
    cl_abap_unit_assert=>assert_equals( exp = `{page} / {pages}` act = ls_form-footer_area-right ).
    cl_abap_unit_assert=>assert_true( ls_form-first_page ).
    cl_abap_unit_assert=>assert_equals( exp = `Delivery` act = ls_form-header_first-center ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = ls_form-space_after ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = ls_form-keep_lines ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    " the export reads them again
    DATA temp600 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp600 ?= mo_test->app( ).
    ls_read = zabapdoc_cl_adoc_pdf_form=>parse( zabapdoc_cl_adoc_pdf_source=>form_text(
                        temp600->code( ) ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Delivery` act = ls_read-header_first-center ).
  ENDMETHOD.

  METHOD field_with_a_format.
    DATA lv_text TYPE i.
    DATA lv_field TYPE i.
    DATA ls_now5 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    lv_text = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ).
    DATA temp601 TYPE string_table.
    CLEAR temp601.
    DATA temp69 LIKE LINE OF temp601.
    temp69 = |{ lv_text - 1 }|.
    INSERT temp69 INTO TABLE temp601.
    mo_test->event( val   = `SELECT`
                    t_arg = temp601 ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `Shipped: ` ).
    mo_test->event( `APPLY` ).
    " the format is chosen above the list of the fields
    mo_test->set_model( path = `/MV_TAB`
                        val  = `FIELDS` ).
    mo_test->event( `TAB` ).
    mo_test->set_model( path = `/MV_FIELD_FORMAT`
                        val  = `date` ).
    lv_field = field_index( path = `VBELN`
                                  kind = `VALUE` ).
    DATA temp603 TYPE string_table.
    CLEAR temp603.
    DATA temp70 LIKE LINE OF temp603.
    temp70 = |{ lv_field - 1 }|.
    INSERT temp70 INTO TABLE temp603.
    mo_test->event( val   = `FIELD`
                    t_arg = temp603 ).
    ls_now5 = form( ).
    FIELD-SYMBOLS <temp605> LIKE LINE OF ls_now5-t_element.
    DATA temp606 LIKE sy-tabix.
    temp606 = sy-tabix.
    READ TABLE ls_now5-t_element INDEX lv_text ASSIGNING <temp605>.
    sy-tabix = temp606.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Shipped: {VBELN:date}` act = <temp605>-text ).
  ENDMETHOD.

  METHOD background_and_font.
    " a PDF as the background of every page; a file that is none is refused
    DATA lv_letterhead TYPE xstring.
    DATA ls_now6 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_now7 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_now8 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_now9 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    lv_letterhead = zabapdoc_cl_adoc_pdf_form=>render( zabapdoc_cl_adoc_pdf_form=>new_form( ) ).
    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = |data:application/pdf;base64,{ zabapdoc_cl_adoc_pdf_context=>conv_encode_x_base64( lv_letterhead ) }| ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `letterhead.pdf` ).
    mo_test->event( `BACKGROUND_UPLOAD` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    ls_now6 = form( ).
    cl_abap_unit_assert=>assert_equals( exp = lv_letterhead act = ls_now6-background ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_HEAD/HAS_BACKGROUND` ) ).
    DATA temp204 TYPE xsdboolean.
    temp204 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp204 ).

    mo_test->set_model( path = `/MV_UPLOAD`
                        val  = `data:font/ttf;base64,AAEC` ).
    mo_test->set_model( path = `/MV_UPLOAD_NAME`
                        val  = `broken.ttf` ).
    mo_test->event( `FONT_UPLOAD` ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( mo_test->messages( ) ) ).
    ls_now7 = form( ).
    cl_abap_unit_assert=>assert_initial( ls_now7-fallback_font ).

    mo_test->event( `BACKGROUND_CLEAR` ).
    ls_now8 = form( ).
    cl_abap_unit_assert=>assert_initial( ls_now8-background ).
    " and what is not on screen survives a roundtrip of something else
    mo_test->event( `APPLY` ).
    ls_now9 = form( ).
    cl_abap_unit_assert=>assert_initial( ls_now9-background ).
  ENDMETHOD.

  METHOD archive_and_e_invoice.
    DATA ls_now10 TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " PDF/A without a font of its own is refused when it prints, and the
    " export shows how an e-invoice is attached
    mo_test->set_model( path = `/MS_HEAD/PDFA`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_now10 = form( ).
    cl_abap_unit_assert=>assert_true( ls_now10-pdfa ).
    mo_test->event( `CODE` ).
    DATA temp205 TYPE xsdboolean.
    temp205 = boolc( mo_test->model( `/MV_CALL` ) CS `attach_invoice( lv_invoice_xml )` ).
    cl_abap_unit_assert=>assert_true( temp205 ).
    DATA temp206 TYPE xsdboolean.
    temp206 = boolc( mo_test->model( `/MV_CALL_CLASSIC` ) CS `attach_invoice` ).
    cl_abap_unit_assert=>assert_false( temp206 ).
  ENDMETHOD.

  METHOD canvas_symbology_and_block.
    " what the canvas draws a QR code and a block with, and what it moves
    DATA lv_row TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA ls_barcode TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    DATA temp607 TYPE string_table.
    CLEAR temp607.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp607.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp607 ).
    mo_test->event( `ADD_BARCODE` ).
    mo_test->set_model( path = `/MS_EDIT/SYMBOLOGY`
                        val  = `QR` ).
    mo_test->set_model( path = `/MS_EDIT/BLOCK`
                        val  = `ROW` ).
    mo_test->set_model( path = `/MS_EDIT/ANGLE`
                        val  = `30` ).
    mo_test->event( `APPLY` ).
    lv_row = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-barcode ) - 1.
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = mo_test->model( |/MT_DESIGN/{ lv_row }/SYMBOLOGY| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `ROW` act = mo_test->model( |/MT_DESIGN/{ lv_row }/BLOCK| ) ).
    cl_abap_unit_assert=>assert_equals( exp = `30.00` act = mo_test->model( |/MT_DESIGN/{ lv_row }/ANGLE| ) ).

    " moved on the canvas: the place changes, the symbology stays
    mo_test->set_model( path = |/MT_DESIGN/{ lv_row }/X|
                        val  = `120` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp609> LIKE LINE OF ls_form-t_element.
    DATA temp610 LIKE sy-tabix.
    temp610 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_row + 1 ASSIGNING <temp609>.
    sy-tabix = temp610.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    ls_barcode = <temp609>.
    cl_abap_unit_assert=>assert_equals( exp = 120 act = ls_barcode-x ).
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = ls_barcode-symbology ).
    cl_abap_unit_assert=>assert_equals( exp = `ROW` act = ls_barcode-block ).
    cl_abap_unit_assert=>assert_equals( exp = 30 act = ls_barcode-angle ).
  ENDMETHOD.

  METHOD html_element.
    " a text that is HTML: its source in the properties, what it says on
    " its row of the list
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_HTML` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp611> LIKE LINE OF ls_form-t_element.
    DATA temp612 LIKE sy-tabix.
    temp612 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp611>.
    sy-tabix = temp612.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabapdoc_cl_adoc_pdf_form=>cs_type-html act = <temp611>-type ).
    FIELD-SYMBOLS <temp613> LIKE LINE OF ls_form-t_element.
    DATA temp614 LIKE sy-tabix.
    temp614 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp613>.
    sy-tabix = temp614.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    DATA temp207 TYPE xsdboolean.
    temp207 = boolc( <temp613>-text CS `<h2>Heading</h2>` ).
    cl_abap_unit_assert=>assert_true( temp207 ).
    cl_abap_unit_assert=>assert_equals( exp = `sap-icon://source-code` act = mo_test->model( `/MT_LIST/0/ICON` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `Heading` act = mo_test->model( `/MT_LIST/0/INFO` ) ).
    " its properties: the source, a font, an alignment, a direction - no
    " markup of the layout, no bookmark
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/HTML` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/TEXT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/FONT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/ALIGN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/RTL` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/COLOR` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/MARKUP` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/POSITION` ) ).
    " and the form prints
    DATA temp208 TYPE xsdboolean.
    temp208 = boolc( mo_test->model( `/MV_PREVIEW` ) CS `data:application/pdf;base64,` ).
    cl_abap_unit_assert=>assert_true( temp208 ).

    " what is typed is the element
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p>Hello <b>world</b></p><p>second</p>` ).
    mo_test->set_model( path = `/MS_EDIT/RTL`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp615> LIKE LINE OF ls_form-t_element.
    DATA temp616 LIKE sy-tabix.
    temp616 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp615>.
    sy-tabix = temp616.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `<p>Hello <b>world</b></p><p>second</p>` act = <temp615>-text ).
    FIELD-SYMBOLS <temp617> LIKE LINE OF ls_form-t_element.
    DATA temp618 LIKE sy-tabix.
    temp618 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp617>.
    sy-tabix = temp618.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp617>-options-rtl ).
    cl_abap_unit_assert=>assert_equals( exp = `Hello world` act = mo_test->model( `/MT_LIST/0/INFO` ) ).
    " an element without a text says so
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p></p>` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `HTML - empty` act = mo_test->model( `/MT_LIST/0/INFO` ) ).
  ENDMETHOD.

  METHOD html_takes_a_field.
    " a field of the class goes into the HTML as into a text, and one the
    " class does not have is reported for it
    DATA lv_field TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    mo_test->event( `ADD_HTML` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p>To: ` ).
    mo_test->set_model( path = `/MV_TAB`
                        val  = `FIELDS` ).
    mo_test->event( `TAB` ).
    lv_field = field_index( path = `ADDRESS-CITY`
                            kind = `VALUE` ).
    DATA temp619 TYPE string_table.
    CLEAR temp619.
    DATA temp71 LIKE LINE OF temp619.
    temp71 = |{ lv_field - 1 }|.
    INSERT temp71 INTO TABLE temp619.
    mo_test->event( val   = `FIELD`
                    t_arg = temp619 ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp621> LIKE LINE OF ls_form-t_element.
    DATA temp622 LIKE sy-tabix.
    temp622 = sy-tabix.
    READ TABLE ls_form-t_element INDEX first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-html ) ASSIGNING <temp621>.
    sy-tabix = temp622.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `<p>To: {ADDRESS-CITY}`
                                        act = <temp621>-text ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `<p>{NOT_THERE}</p>` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/UNKNOWN` ) ).
  ENDMETHOD.

  METHOD html_on_the_canvas.
    " the canvas has no HTML: it is given a text that says what the HTML
    " says, in the box of the element - and what comes back of it is the
    " place and the size, never the text
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lv_html TYPE string.
    DATA temp623 TYPE string_table.
    CLEAR temp623.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp623.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp623 ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_HTML` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp625> LIKE LINE OF ls_form-t_element.
    DATA temp626 LIKE sy-tabix.
    temp626 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp625>.
    sy-tabix = temp626.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    lv_html = <temp625>-text.
    FIELD-SYMBOLS <temp627> LIKE LINE OF ls_form-t_element.
    DATA temp628 LIKE sy-tabix.
    temp628 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp627>.
    sy-tabix = temp628.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 120 act = <temp627>-w ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/POSITION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/WIDTH` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `TEXT` act = mo_test->model( `/MT_DESIGN/0/TYPE` ) ).
    cl_abap_unit_assert=>assert_equals( exp = |Heading\nA paragraph with a bold and an italic word.\none\ntwo|
                                        act = mo_test->model( `/MT_DESIGN/0/TEXT` ) ).

    " dragged and sized on the canvas
    mo_test->set_model( path = `/MT_DESIGN/0/X`
                        val  = 35 ).
    mo_test->set_model( path = `/MT_DESIGN/0/W`
                        val  = 90 ).
    mo_test->set_model( path = `/MT_DESIGN/0/TEXT`
                        val  = `typed on the canvas` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp629> LIKE LINE OF ls_form-t_element.
    DATA temp630 LIKE sy-tabix.
    temp630 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp629>.
    sy-tabix = temp630.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabapdoc_cl_adoc_pdf_form=>cs_type-html act = <temp629>-type ).
    FIELD-SYMBOLS <temp631> LIKE LINE OF ls_form-t_element.
    DATA temp632 LIKE sy-tabix.
    temp632 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp631>.
    sy-tabix = temp632.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = lv_html act = <temp631>-text ).
    FIELD-SYMBOLS <temp633> LIKE LINE OF ls_form-t_element.
    DATA temp634 LIKE sy-tabix.
    temp634 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp633>.
    sy-tabix = temp634.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 35 act = <temp633>-x ).
    FIELD-SYMBOLS <temp635> LIKE LINE OF ls_form-t_element.
    DATA temp636 LIKE sy-tabix.
    temp636 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp635>.
    sy-tabix = temp636.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 90 act = <temp635>-w ).
    " a text next to it is still a text the canvas can change
    mo_test->event( `ADD_TEXT` ).
    mo_test->set_model( path = `/MT_DESIGN/1/TEXT`
                        val  = `typed on the canvas` ).
    mo_test->event( `DESIGN` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp637> LIKE LINE OF ls_form-t_element.
    DATA temp638 LIKE sy-tabix.
    temp638 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp637>.
    sy-tabix = temp638.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `typed on the canvas` act = <temp637>-text ).
    FIELD-SYMBOLS <temp639> LIKE LINE OF ls_form-t_element.
    DATA temp640 LIKE sy-tabix.
    temp640 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp639>.
    sy-tabix = temp640.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = lv_html act = <temp639>-text ).
  ENDMETHOD.

  METHOD right_to_left.
    " a form from right to left, and a table of its own direction
    DATA lv_before TYPE string.
    DATA lv_table TYPE i.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    lv_before = mo_test->model( `/MV_PREVIEW` ).
    mo_test->set_model( path = `/MS_HEAD/RTL`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_true( ls_form-rtl ).
    cl_abap_unit_assert=>assert_differs( exp = lv_before act = mo_test->model( `/MV_PREVIEW` ) ).
    " it is part of what Export shows
    DATA temp209 TYPE xsdboolean.
    temp209 = boolc( zabapdoc_cl_adoc_pdf_form=>stringify( ls_form ) CS `<RTL>X</RTL>` ).
    cl_abap_unit_assert=>assert_true( temp209 ).
    mo_test->set_model( path = `/MS_HEAD/RTL`
                        val  = abap_false ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_false( form( )-rtl ).

    " one table alone
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    DATA temp641 TYPE string_table.
    CLEAR temp641.
    DATA temp72 LIKE LINE OF temp641.
    temp72 = |{ lv_table - 1 }|.
    INSERT temp72 INTO TABLE temp641.
    mo_test->event( val   = `SELECT`
                    t_arg = temp641 ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_SHOW/RTL` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_EDIT/RTL` ) ).
    mo_test->set_model( path = `/MS_EDIT/RTL`
                        val  = abap_true ).
    mo_test->event( `APPLY` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp643> LIKE LINE OF ls_form-t_element.
    DATA temp644 LIKE sy-tabix.
    temp644 = sy-tabix.
    READ TABLE ls_form-t_element INDEX lv_table ASSIGNING <temp643>.
    sy-tabix = temp644.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_true( <temp643>-options-rtl ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MS_EDIT/RTL` ) ).
    " a text has no direction of its own
    DATA temp645 TYPE string_table.
    CLEAR temp645.
    DATA temp73 LIKE LINE OF temp645.
    temp73 = |{ first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-text ) - 1 }|.
    INSERT temp73 INTO TABLE temp645.
    mo_test->event( val   = `SELECT`
                    t_arg = temp645 ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MS_SHOW/RTL` ) ).
  ENDMETHOD.

  METHOD broken_form_is_no_download.
    " a form that printed once and does not print now: its file is not the
    " printout of before - the user would take it for the form on screen
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `red` ).
    mo_test->event( `APPLY` ).
    mo_test->event( `DOWNLOAD` ).
    DATA temp210 TYPE xsdboolean.
    temp210 = boolc( mo_test->response( ) CS `DOWNLOAD_B64_FILE` ).
    cl_abap_unit_assert=>assert_false( temp210 ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).
    " and it is a file again once the form prints
    mo_test->set_model( path = `/MS_EDIT/COLOR`
                        val  = `FF0000` ).
    mo_test->event( `DOWNLOAD` ).
    DATA temp211 TYPE xsdboolean.
    temp211 = boolc( mo_test->response( ) CS `DOWNLOAD_B64_FILE` ).
    cl_abap_unit_assert=>assert_true( temp211 ).
  ENDMETHOD.

  METHOD dates_of_a_json_document.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    " JSON has no date: a system writes one as 2026-03-01, a time as
    " 14:05:09, a point in time as both
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = replace( val  = a_class( )
                                        sub  = |    DATA vbeln   TYPE string.\n|
                                        with = |    DATA vbeln   TYPE string.\n    DATA erdat   TYPE d.\n| &&
                                               |    DATA wadat   TYPE d.\n    DATA fkdat   TYPE d.\n    DATA erzet   TYPE t.\n| ) ).
    mo_test->event( `PASTE_OPEN` ).
    mo_test->event( `SAMPLE_EDIT` ).
    mo_test->set_model( path = `/MV_SAMPLE_JSON`
                        val  = `{ "ERDAT": "2026-03-01", "WADAT": "2026-03-02T00:00:00", "FKDAT": "20260303", "ERZET": "14:05:09" }` ).
    mo_test->event( `SAMPLE_APPLY` ).
    cl_abap_unit_assert=>assert_initial( mo_test->messages( ) ).
    DATA temp647 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp647 ?= mo_test->app( ).
    lo_app = temp647.
    FIELD-SYMBOLS <temp648> LIKE LINE OF lo_app->mt_value.
    DATA temp649 LIKE sy-tabix.
    temp649 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `ERDAT` ASSIGNING <temp648>.
    sy-tabix = temp649.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `20260301` act = <temp648>-value ).
    FIELD-SYMBOLS <temp650> LIKE LINE OF lo_app->mt_value.
    DATA temp651 LIKE sy-tabix.
    temp651 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `WADAT` ASSIGNING <temp650>.
    sy-tabix = temp651.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `20260302` act = <temp650>-value ).
    FIELD-SYMBOLS <temp652> LIKE LINE OF lo_app->mt_value.
    DATA temp653 LIKE sy-tabix.
    temp653 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `FKDAT` ASSIGNING <temp652>.
    sy-tabix = temp653.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `20260303` act = <temp652>-value ).
    FIELD-SYMBOLS <temp654> LIKE LINE OF lo_app->mt_value.
    DATA temp655 LIKE sy-tabix.
    temp655 = sy-tabix.
    READ TABLE lo_app->mt_value WITH KEY path = `ERZET` ASSIGNING <temp654>.
    sy-tabix = temp655.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `140509` act = <temp654>-value ).
  ENDMETHOD.

  METHOD blocks_have_their_own_names.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lt_name TYPE string_table.
    FIELD-SYMBOLS <element> LIKE LINE OF ls_form-t_element.
    " an element names its block: two of one name would both print it
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_REPEAT` ).
    mo_test->event( `ADD_REPEAT` ).
    mo_test->event( `DUPLICATE` ).
    mo_test->event( `DUPLICATE` ).
    mo_test->event( `COPY` ).
    mo_test->event( `PASTE_ELEMENTS` ).
    ls_form = form( ).
    LOOP AT ls_form-t_element ASSIGNING <element>.
      DATA temp212 TYPE xsdboolean.
      DATA temp15 LIKE sy-subrc.
      DATA temp16 LIKE sy-subrc.
      DATA temp17 LIKE sy-tabix.
      temp16 = sy-subrc.
      temp17 = sy-tabix.
      READ TABLE lt_name WITH KEY table_line = <element>-name TRANSPORTING NO FIELDS.
      temp15 = sy-subrc.
      sy-subrc = temp16.
      sy-tabix = temp17.
      temp212 = boolc( temp15 = 0 ).
      cl_abap_unit_assert=>assert_false( act = temp212
                                         msg = <element>-name ).
      INSERT <element>-name INTO TABLE lt_name.
    ENDLOOP.
    cl_abap_unit_assert=>assert_equals( exp = 5 act = lines( lt_name ) ).
    FIELD-SYMBOLS <temp656> LIKE LINE OF lt_name.
    DATA temp657 LIKE sy-tabix.
    temp657 = sy-tabix.
    READ TABLE lt_name INDEX 1 ASSIGNING <temp656>.
    sy-tabix = temp657.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Block` act = <temp656> ).
  ENDMETHOD.

  METHOD block_copied_with_its_rows.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a block and its text, both ticked: the copy is a block with a text of
    " its own - not a second text in the first one
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_REPEAT` ).
    mo_test->event( `ADD_TEXT` ).
    DATA temp658 TYPE string_table.
    CLEAR temp658.
    INSERT `1` INTO TABLE temp658.
    INSERT `0` INTO TABLE temp658.
    INSERT `On` INTO TABLE temp658.
    mo_test->event( val   = `MOVE`
                    t_arg = temp658 ).
    mo_test->set_model( path = `/MV_MULTI`
                        val  = abap_true ).
    mo_test->event( `MULTI` ).
    mo_test->set_model( path = `/MT_LIST/0/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/1/MARK`
                        val  = abap_true ).
    mo_test->event( `COPY` ).
    mo_test->event( `PASTE_ELEMENTS` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 4 act = lines( ls_form-t_element ) ).
    " Block, its text, and behind it the copy with its own
    FIELD-SYMBOLS <temp660> LIKE LINE OF ls_form-t_element.
    DATA temp661 LIKE sy-tabix.
    temp661 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp660>.
    sy-tabix = temp661.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp74> LIKE LINE OF ls_form-t_element.
    DATA temp75 LIKE sy-tabix.
    temp75 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp74>.
    sy-tabix = temp75.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp660>-name act = <temp74>-block ).
    FIELD-SYMBOLS <temp662> LIKE LINE OF ls_form-t_element.
    DATA temp663 LIKE sy-tabix.
    temp663 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp662>.
    sy-tabix = temp663.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabapdoc_cl_adoc_pdf_form=>cs_type-repeat act = <temp662>-type ).
    FIELD-SYMBOLS <temp664> LIKE LINE OF ls_form-t_element.
    DATA temp665 LIKE sy-tabix.
    temp665 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp664>.
    sy-tabix = temp665.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp76> LIKE LINE OF ls_form-t_element.
    DATA temp77 LIKE sy-tabix.
    temp77 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp76>.
    sy-tabix = temp77.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_differs( exp = <temp664>-name act = <temp76>-name ).
    FIELD-SYMBOLS <temp666> LIKE LINE OF ls_form-t_element.
    DATA temp667 LIKE sy-tabix.
    temp667 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp666>.
    sy-tabix = temp667.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp78> LIKE LINE OF ls_form-t_element.
    DATA temp79 LIKE sy-tabix.
    temp79 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp78>.
    sy-tabix = temp79.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = <temp666>-name act = <temp78>-block ).

    " and the same with Duplicate: a block, and one text in each
    mo_test->event( `UNDO` ).
    mo_test->set_model( path = `/MT_LIST/0/MARK`
                        val  = abap_true ).
    mo_test->set_model( path = `/MT_LIST/1/MARK`
                        val  = abap_true ).
    mo_test->event( `MULTI_DUPLICATE` ).
    ls_form = form( ).
    cl_abap_unit_assert=>assert_equals( exp = 4 act = lines( ls_form-t_element ) ).
    FIELD-SYMBOLS <temp668> LIKE LINE OF ls_form-t_element.
    DATA temp669 LIKE sy-tabix.
    temp669 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp668>.
    sy-tabix = temp669.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Block` act = <temp668>-name ).
    FIELD-SYMBOLS <temp670> LIKE LINE OF ls_form-t_element.
    DATA temp671 LIKE sy-tabix.
    temp671 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 2 ASSIGNING <temp670>.
    sy-tabix = temp671.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Block copy` act = <temp670>-name ).
    FIELD-SYMBOLS <temp672> LIKE LINE OF ls_form-t_element.
    DATA temp673 LIKE sy-tabix.
    temp673 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 3 ASSIGNING <temp672>.
    sy-tabix = temp673.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Block` act = <temp672>-block ).
    FIELD-SYMBOLS <temp674> LIKE LINE OF ls_form-t_element.
    DATA temp675 LIKE sy-tabix.
    temp675 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 4 ASSIGNING <temp674>.
    sy-tabix = temp675.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `Block copy` act = <temp674>-block ).
  ENDMETHOD.

  METHOD renamed_block_keeps_its_rows.
    " the block gets a name that says something: its elements stay in it
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_REPEAT` ).
    mo_test->event( `ADD_TEXT` ).
    DATA temp676 TYPE string_table.
    CLEAR temp676.
    INSERT `1` INTO TABLE temp676.
    INSERT `0` INTO TABLE temp676.
    INSERT `On` INTO TABLE temp676.
    mo_test->event( val   = `MOVE`
                    t_arg = temp676 ).
    DATA temp678 TYPE string_table.
    CLEAR temp678.
    INSERT `0` INTO TABLE temp678.
    mo_test->event( val   = `SELECT`
                    t_arg = temp678 ).
    mo_test->set_model( path = `/MS_EDIT/NAME`
                        val  = `Items` ).
    mo_test->event( `APPLY` ).
    cl_abap_unit_assert=>assert_equals( exp = `Items` act = element( 1 )-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Items` act = element( 2 )-block ).
  ENDMETHOD.

  METHOD import_and_export_are_one.
    DATA lv_code TYPE string.
    DATA lv_source TYPE string.
    " what was exported comes out as it went in: no line is added, and
    " neither the ABAP Doc of the class nor a comment between its two parts
    " is lost
    DATA temp680 TYPE string_table.
    CLEAR temp680.
    INSERT `LETTER` INTO TABLE temp680.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp680 ).
    DATA temp682 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp682 ?= mo_test->app( ).
    lv_code = temp682->code( ).
    DO 2 TIMES.
      lv_source = lv_code.
      IF sy-index = 2.
        lv_source = |"! <p>A letter</p>\n{ replace( val  = lv_code
                                                    sub  = |\nENDCLASS.\n\n|
                                                    with = |\nENDCLASS.\n\n\n\n* the methods\n| ) }|.
      ENDIF.
      mo_test->event( `PASTE` ).
      mo_test->set_model( path = `/MV_PASTE`
                          val  = lv_source ).
      mo_test->event( `PASTE_OPEN` ).
      DATA temp683 TYPE REF TO /z2ui5/cl_pdf_editor.
      temp683 ?= mo_test->app( ).
      cl_abap_unit_assert=>assert_equals( exp = lv_source act = temp683->code( ) ).
    ENDDO.
  ENDMETHOD.

  METHOD renamed_class_is_exported.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    DATA lv_code TYPE string.
    " the class gets another name in the code editor: its implementation,
    " which is not on screen, is that of the class of this name
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = a_class( ) ).
    mo_test->event( `PASTE_OPEN` ).
    DATA temp684 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp684 ?= mo_test->app( ).
    lo_app = temp684.
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lo_app->mv_definition
                                        sub  = `zcl_not_here`
                                        with = `zcl_other` ) ).
    mo_test->event( `MODEL` ).
    DATA temp685 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp685 ?= mo_test->app( ).
    lv_code = temp685->code( ).
    DATA temp213 TYPE xsdboolean.
    temp213 = boolc( lv_code CS `CLASS zcl_other DEFINITION` ).
    cl_abap_unit_assert=>assert_true( temp213 ).
    DATA temp214 TYPE xsdboolean.
    temp214 = boolc( lv_code CS `CLASS zcl_other IMPLEMENTATION.` ).
    cl_abap_unit_assert=>assert_true( temp214 ).
    DATA temp215 TYPE xsdboolean.
    temp215 = boolc( lv_code CS `zcl_not_here` ).
    cl_abap_unit_assert=>assert_false( temp215 ).
    DATA temp216 TYPE xsdboolean.
    temp216 = boolc( lv_code CS |  METHOD read.\n    vbeln = `1`.\n  ENDMETHOD.| ).
    cl_abap_unit_assert=>assert_true( temp216 ).
  ENDMETHOD.

  METHOD typed_and_closed_is_drafted.
    DATA lv_table TYPE i.
    DATA ls_table TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_element.
    DATA lo_app TYPE REF TO /z2ui5/cl_pdf_editor.
    " the dialog of a column closed with Escape: what was typed is in the
    " form, and so it is in the draft a reload brings back
    lv_table = first_of( zabapdoc_cl_adoc_pdf_form=>cs_type-table ).
    DATA temp686 TYPE string_table.
    CLEAR temp686.
    DATA temp80 LIKE LINE OF temp686.
    temp80 = |{ lv_table - 1 }|.
    INSERT temp80 INTO TABLE temp686.
    mo_test->event( val   = `SELECT`
                    t_arg = temp686 ).
    DATA temp688 TYPE string_table.
    CLEAR temp688.
    INSERT `1` INTO TABLE temp688.
    mo_test->event( val   = `COLUMN_MORE`
                    t_arg = temp688 ).
    mo_test->set_model( path = `/MT_COLUMN/1/SYMBOLOGY`
                        val  = zabapdoc_cl_adoc_pdf_barcode=>cs_type-qr ).
    mo_test->event( `POPUP_CLOSED` ).
    ls_table = element( lv_table ).
    FIELD-SYMBOLS <temp690> LIKE LINE OF ls_table-t_column.
    DATA temp691 LIKE sy-tabix.
    temp691 = sy-tabix.
    READ TABLE ls_table-t_column INDEX 2 ASSIGNING <temp690>.
    sy-tabix = temp691.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = zabapdoc_cl_adoc_pdf_barcode=>cs_type-qr act = <temp690>-symbology ).
    DATA temp217 TYPE xsdboolean.
    temp217 = boolc( mo_test->response( ) CS `STORE_DATA` ).
    cl_abap_unit_assert=>assert_true( temp217 ).
    DATA temp692 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp692 ?= mo_test->app( ).
    lo_app = temp692.
    cl_abap_unit_assert=>assert_equals( exp = lo_app->code( ) act = lo_app->ms_draft-value ).
    " a tab alone stores nothing
    mo_test->event( `TAB` ).
    DATA temp218 TYPE xsdboolean.
    temp218 = boolc( mo_test->response( ) CS `STORE_DATA` ).
    cl_abap_unit_assert=>assert_false( temp218 ).
  ENDMETHOD.

  METHOD other_message_of_the_class.
    DATA lv_definition TYPE string.
    " one message goes and another one comes: the strip above the code says
    " the one of now
    DATA temp693 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp693 ?= mo_test->app( ).
    lv_definition = temp693->mv_definition.
    mo_test->set_model( path = `/MV_TAB`
                        val  = `CLASS` ).
    mo_test->event( `TAB` ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lv_definition
                                        sub  = `ENDCLASS.`
                                        with = `` ) ).
    mo_test->event( `MODEL` ).
    DATA temp219 TYPE xsdboolean.
    temp219 = boolc( mo_test->view_xml( ) CS `ENDCLASS. is missing` ).
    cl_abap_unit_assert=>assert_true( temp219 ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lv_definition
                                        sub  = `INTERFACES `
                                        with = `" ` ) ).
    mo_test->event( `MODEL` ).
    DATA temp220 TYPE xsdboolean.
    temp220 = boolc( mo_test->view_xml( ) CS `ENDCLASS. is missing` ).
    cl_abap_unit_assert=>assert_false( temp220 ).
    DATA temp221 TYPE xsdboolean.
    temp221 = boolc( mo_test->view_xml( ) CS `showIcon="true"` ).
    cl_abap_unit_assert=>assert_true( temp221 ).
  ENDMETHOD.

  METHOD values_in_any_case.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " the engine reads these in any case, a select has one spelling - and
    " one that finds no item of its key goes to its first and writes it back
    mo_test->event( `PASTE` ).
    mo_test->set_model(
        path = `/MV_PASTE`
        val  = `<form version="1"><FORMAT>a5</FORMAT><ORIENTATION>landscape</ORIENTATION><T_ELEMENT>` &&
               `<item><TYPE>BARCODE</TYPE><TEXT>4711</TEXT><SYMBOLOGY>qr</SYMBOLOGY></item>` &&
               `<item><TYPE>TABLE</TYPE><SOURCE>T_ITEMS</SOURCE><T_COLUMN><item><NAME>POSNR</NAME><ALIGN>r</ALIGN></item>` &&
               `<item><NAME>ARKTX</NAME></item></T_COLUMN><OPTIONS><BORDER>rows</BORDER></OPTIONS></item>` &&
               `<item><TYPE>REPEAT</TYPE><NAME>Rows</NAME><SOURCE>T_ITEMS</SOURCE></item>` &&
               `<item><TYPE>TEXT</TYPE><TEXT>a</TEXT><ALIGN>c</ALIGN><BLOCK>rows</BLOCK></item></T_ELEMENT></form>` ).
    mo_test->event( `PASTE_OPEN` ).
    cl_abap_unit_assert=>assert_equals( exp = `A5` act = mo_test->model( `/MS_HEAD/FORMAT` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `L` act = mo_test->model( `/MS_HEAD/ORIENTATION` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `QR` act = mo_test->model( `/MS_EDIT/SYMBOLOGY` ) ).
    ls_form = form( ).
    DATA temp694 TYPE string_table.
    CLEAR temp694.
    INSERT `1` INTO TABLE temp694.
    mo_test->event( val   = `SELECT`
                    t_arg = temp694 ).
    cl_abap_unit_assert=>assert_equals( exp = `ROWS` act = mo_test->model( `/MS_EDIT/BORDER` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `R` act = mo_test->model( `/MT_COLUMN/0/ALIGN` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `L` act = mo_test->model( `/MT_COLUMN/1/ALIGN` ) ).
    " an element of a block is offered the fields of its rows
    DATA temp696 TYPE string_table.
    CLEAR temp696.
    INSERT `3` INTO TABLE temp696.
    mo_test->event( val   = `SELECT`
                    t_arg = temp696 ).
    cl_abap_unit_assert=>assert_equals( exp = `C` act = mo_test->model( `/MS_EDIT/ALIGN` ) ).
    DATA temp698 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp698 ?= mo_test->app( ).
    DATA temp222 TYPE xsdboolean.
    DATA temp18 LIKE sy-subrc.
    READ TABLE temp698->mt_insert WITH KEY kind = zabapdoc_cl_adoc_pdf_form=>cs_field_kind-column TRANSPORTING NO FIELDS.
    temp18 = sy-subrc.
    temp222 = boolc( temp18 = 0 ).
    cl_abap_unit_assert=>assert_true(
        temp222 ).
    " what is on screen in the one spelling is no change of the form
    cl_abap_unit_assert=>assert_equals( exp = ls_form act = form( ) ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
  ENDMETHOD.

  METHOD layout_of_a_broken_form.
    DATA ls_before TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " a form that does not print cannot be laid out: it stays in the flow
    " instead of lying on the canvas in one heap
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_BARCODE` ).
    mo_test->set_model( path = `/MS_EDIT/SYMBOLOGY`
                        val  = `EAN13` ).
    mo_test->set_model( path = `/MS_EDIT/TEXT`
                        val  = `no digits` ).
    mo_test->event( `APPLY` ).
    ls_before = form( ).
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_true ).
    mo_test->event( `LAYOUT` ).
    cl_abap_unit_assert=>assert_not_initial( mo_test->messages( ) ).
    cl_abap_unit_assert=>assert_equals( exp = ls_before act = form( ) ).
  ENDMETHOD.

  METHOD canvas_to_flow_keeps_blocks.
    " on a canvas the place of an element of a block counts from the top of
    " the block: 2 mm there is not the top of the page
    mo_test->event( `PASTE` ).
    mo_test->set_model(
        path = `/MV_PASTE`
        val  = `<form version="1"><FORMAT>A4</FORMAT><ABSOLUTE>X</ABSOLUTE><T_ELEMENT>` &&
               `<item><TYPE>TEXT</TYPE><NAME>Head</NAME><X>20</X><Y>30</Y><TEXT>Head</TEXT></item>` &&
               `<item><TYPE>REPEAT</TYPE><NAME>Rows</NAME><SOURCE>T_ITEMS</SOURCE><X>20</X><Y>60</Y><H>10</H></item>` &&
               `<item><TYPE>TEXT</TYPE><NAME>Second</NAME><X>20</X><Y>5</Y><TEXT>b</TEXT><BLOCK>Rows</BLOCK></item>` &&
               `<item><TYPE>TEXT</TYPE><NAME>First</NAME><X>20</X><Y>1</Y><TEXT>a</TEXT><BLOCK>Rows</BLOCK></item>` &&
               `<item><TYPE>TEXT</TYPE><NAME>Foot</NAME><X>20</X><Y>200</Y><TEXT>Foot</TEXT></item>` &&
               `</T_ELEMENT></form>` ).
    mo_test->event( `PASTE_OPEN` ).
    mo_test->set_model( path = `/MS_HEAD/ABSOLUTE`
                        val  = abap_false ).
    mo_test->event( `LAYOUT` ).
    cl_abap_unit_assert=>assert_equals( exp = `Head` act = element( 1 )-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Rows` act = element( 2 )-name ).
    cl_abap_unit_assert=>assert_equals( exp = `First` act = element( 3 )-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Second` act = element( 4 )-name ).
    cl_abap_unit_assert=>assert_equals( exp = `Foot` act = element( 5 )-name ).
  ENDMETHOD.

  METHOD whole_class_in_the_editor.
    DATA lv_code TYPE string.
    " a class is imported, and another one pasted whole into the code
    " editor: its implementation is the one that is exported, and the only one
    mo_test->event( `PASTE` ).
    mo_test->set_model( path = `/MV_PASTE`
                        val  = a_class( ) ).
    mo_test->event( `PASTE_OPEN` ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = a_class( )
                                        sub  = `zcl_not_here`
                                        with = `zcl_other`
                                        occ  = 0 ) ).
    mo_test->event( `MODEL` ).
    DATA temp699 TYPE REF TO /z2ui5/cl_pdf_editor.
    temp699 ?= mo_test->app( ).
    lv_code = temp699->code( ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = count( val = lv_code sub = ` IMPLEMENTATION.` ) ).
    DATA temp223 TYPE xsdboolean.
    temp223 = boolc( lv_code CS `zcl_not_here` ).
    cl_abap_unit_assert=>assert_false( temp223 ).
  ENDMETHOD.

  METHOD numbers_have_decimals.
    DATA lv_xml TYPE string.
    " a StepInput without a precision shows whole numbers and cuts what is
    " typed: 8.5 pt was 9, 21.75 mm was 21. Only two numbers are whole ones
    lv_xml = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_equals( exp = count( val = lv_xml sub = `<StepInput` ) - 2
                                        act = count( val = lv_xml sub = `displayValuePrecision="2"` ) ).
  ENDMETHOD.

  METHOD formats_of_both_selects.
    DATA lv_xml TYPE string.
    " Insert as is on the tab Fields and next to the text, of one value: a
    " select without an item of its key goes to its first and writes it back
    mo_test->set_model( path = `/MV_TAB`
                        val  = `FIELDS` ).
    mo_test->event( `TAB` ).
    lv_xml = mo_test->view_xml( ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = count( val = lv_xml sub = `key="amount"` ) ).
    cl_abap_unit_assert=>assert_equals( exp = 2 act = count( val = lv_xml sub = `key="quantity"` ) ).
  ENDMETHOD.

  METHOD canvas_measures_a_table.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    " the canvas makes a table as high as its rows are and reports that, right
    " after the form is on screen and again after every step taken back
    DATA temp700 TYPE string_table.
    CLEAR temp700.
    INSERT `DELIVERY_CANVAS` INTO TABLE temp700.
    mo_test->event( val   = `SAMPLE`
                    t_arg = temp700 ).
    mo_test->set_model( path = `/MT_DESIGN/5/H`
                        val  = `23.74` ).
    mo_test->event( `DESIGN` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp702> LIKE LINE OF ls_form-t_element.
    DATA temp703 LIKE sy-tabix.
    temp703 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 6 ASSIGNING <temp702>.
    sy-tabix = temp703.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `23.74` act = |{ <temp702>-h }| ).

    " a step, taken back, with a height of the table that is another one
    mo_test->set_model( path = `/MT_DESIGN/7/Y`
                        val  = `200` ).
    mo_test->event( `DESIGN` ).
    mo_test->event( `UNDO` ).
    mo_test->set_model( path = `/MT_DESIGN/5/H`
                        val  = `25` ).
    mo_test->event( `DESIGN` ).
    cl_abap_unit_assert=>assert_equals( exp = `false` act = mo_test->model( `/MV_CAN_UNDO` ) ).
    cl_abap_unit_assert=>assert_equals( exp = `true` act = mo_test->model( `/MV_CAN_REDO` ) ).
    mo_test->event( `REDO` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp704> LIKE LINE OF ls_form-t_element.
    DATA temp705 LIKE sy-tabix.
    temp705 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 8 ASSIGNING <temp704>.
    sy-tabix = temp705.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `200.00` act = |{ <temp704>-y }| ).
  ENDMETHOD.

  METHOD keys_after_a_dialog.
    DATA lt_event TYPE string_table.
    DATA lv_event TYPE string.
    DATA lv_response TYPE string.
    " the button of a dialog closes it by an event: closed by the frontend
    " alone, nobody would give the form its Ctrl+Z back
    mo_test->set_model( path = `/MV_TAB`
                        val  = `ELEMENTS` ).
    mo_test->event( `TAB` ).
    DATA temp706 TYPE string_table.
    CLEAR temp706.
    INSERT `PASTE` INTO TABLE temp706.
    INSERT `CODE` INTO TABLE temp706.
    INSERT `CHECK` INTO TABLE temp706.
    INSERT `SAMPLES` INTO TABLE temp706.
    INSERT `SAMPLE_EDIT` INTO TABLE temp706.
    lt_event = temp706.
    LOOP AT lt_event INTO lv_event.
      mo_test->event( lv_event ).
      DATA temp224 TYPE xsdboolean.
      temp224 = boolc( mo_test->popup_xml( ) CS `POPUP_CLOSE` && `'` ).
      cl_abap_unit_assert=>assert_true( act = temp224
                                        msg = lv_event ).
      mo_test->event( `POPUP_CLOSE` ).
      lv_response = mo_test->response( ).
      DATA temp225 TYPE xsdboolean.
      temp225 = boolc( lv_response CS `UNDO_KEY` ).
      cl_abap_unit_assert=>assert_true( act = temp225
                                        msg = lv_event ).
    ENDLOOP.
  ENDMETHOD.

  METHOD new_table_of_the_class.
    DATA ls_form TYPE zabapdoc_cl_adoc_pdf_form=>ty_s_form.
    DATA lv_definition TYPE string.
    " a new table prints rows of the class, as a new block and a new barcode
    " do: its first table with the first two columns, whatever they are called
    lv_definition = mo_test->model( `/MV_DEFINITION` ).
    mo_test->set_model( path = `/MV_DEFINITION`
                        val  = replace( val  = lv_definition
                                        sub  = `t_items`
                                        with = `t_lines`
                                        occ  = 0 ) ).
    mo_test->event( `MODEL` ).
    mo_test->event( `NEW` ).
    mo_test->event( `ADD_TABLE` ).
    ls_form = form( ).
    FIELD-SYMBOLS <temp708> LIKE LINE OF ls_form-t_element.
    DATA temp709 LIKE sy-tabix.
    temp709 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp708>.
    sy-tabix = temp709.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `T_LINES` act = <temp708>-source ).
    FIELD-SYMBOLS <temp710> LIKE LINE OF ls_form-t_element.
    DATA temp711 LIKE sy-tabix.
    temp711 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp710>.
    sy-tabix = temp711.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = 2 act = lines( <temp710>-t_column ) ).
    FIELD-SYMBOLS <temp712> LIKE LINE OF ls_form-t_element.
    DATA temp713 LIKE sy-tabix.
    temp713 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp712>.
    sy-tabix = temp713.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp81> LIKE LINE OF <temp712>-t_column.
    DATA temp82 LIKE sy-tabix.
    temp82 = sy-tabix.
    READ TABLE <temp712>-t_column INDEX 1 ASSIGNING <temp81>.
    sy-tabix = temp82.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `POSNR` act = <temp81>-name ).
    FIELD-SYMBOLS <temp714> LIKE LINE OF ls_form-t_element.
    DATA temp715 LIKE sy-tabix.
    temp715 = sy-tabix.
    READ TABLE ls_form-t_element INDEX 1 ASSIGNING <temp714>.
    sy-tabix = temp715.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    FIELD-SYMBOLS <temp83> LIKE LINE OF <temp714>-t_column.
    DATA temp84 LIKE sy-tabix.
    temp84 = sy-tabix.
    READ TABLE <temp714>-t_column INDEX 2 ASSIGNING <temp83>.
    sy-tabix = temp84.
    IF sy-subrc <> 0.
      ASSERT 1 = 0.
    ENDIF.
    cl_abap_unit_assert=>assert_equals( exp = `MATNR` act = <temp83>-name ).
  ENDMETHOD.

ENDCLASS.
