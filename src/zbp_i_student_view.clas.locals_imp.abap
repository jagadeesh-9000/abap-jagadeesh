CLASS lhc_ZI_STUDENT_VIEW DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_student_view RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_student_view RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_student_view RESULT result.

    METHODS setAdmitted FOR MODIFY
      IMPORTING keys FOR ACTION zi_student_view~setAdmitted RESULT result.
    METHODS validateAge FOR VALIDATE ON SAVE
      IMPORTING keys FOR ZI_STUDENT_VIEW~validateAge.
    METHODS updateCourseDuration FOR DETERMINE ON SAVE
      IMPORTING keys FOR ZI_STUDENT_VIEW~updateCourseDuration.
    METHODS updateFee FOR DETERMINE ON SAVE
      IMPORTING keys FOR ZI_STUDENT_VIEW~updateFee.

ENDCLASS.

CLASS lhc_ZI_STUDENT_VIEW IMPLEMENTATION.



  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.





  ENDMETHOD.

  METHOD get_instance_features.

  READ ENTITIES OF zi_student_view in LOCAL MODE
  ENTITY zi_student_view
  FIELDS ( Status ) wITH corrESPONDING #( keys )
 RESULT DATA(studentadmitted).

  result =
  VALUE #(
  FOR stud In studentadmitted
  let statusval = COND #( WHEN stud-Status = abap_true
                    THEN if_abap_behv=>fc-o-disabled
                     else if_abap_behv=>fc-o-enabled )
                     IN ( %tky = stud-%tky
                     %action-setAdmitted = statusval ) ).




  ENDMETHOD.



  METHOD setAdmitted.

  READ ENTITIES OF zi_student_view
  IN LOCAL MODE
  ENTITY zi_student_view
    FIELDS ( Status )
    WITH CORRESPONDING #( keys )
    RESULT DATA(studentdata)
    FAILED failed.

  IF failed IS NOT INITIAL.
    RETURN.
  ENDIF.


    MODIFY ENTITIES OF zi_student_view IN LOCAL MODE
    ENTITY zi_student_view
    UPDATE
    FIELDS ( Status )
    WITH VALUE #(
      FOR studentrec IN studentdata (
        %tky   = studentrec-%tky
        Status = COND abap_bool(
                   WHEN studentrec-Status = abap_true
                   THEN abap_false
                   ELSE abap_true
                 )
      )
    )
    FAILED   failed
    REPORTED reported.

  READ ENTITIES OF zi_student_view IN LOCAL MODE
    ENTITY zi_student_view
    ALL FIELDS
    WITH CORRESPONDING #( keys )
    RESULT DATA(updated_data).

      result = VALUE #(
    FOR studentrec IN updated_data (
      %tky    = studentrec-%tky
      %param  = studentrec
    )
  ).




  ENDMETHOD.

  METHOD validateAge.
   READ ENTITIES OF zi_student_view IN LOCAL MODE
   ENTITY zi_student_view
   FIELDS ( Age ) With CORRESPONDING #( Keys )
   RESULT DATA(StudentsAge).

  Loop AT studentsage INTO DATA(studentAge).

  if studentAge-Age < 21.
  AppEND vALUE #( %tky = studentage-%tky ) to failed-zi_student_view.

   APPEND VALUE #( %tky = keys[ 1 ]-%tky
                    %msg = new_message_with_text(
                    severity = if_abap_behv_message=>severity-error
                    text = 'Age can  not be less then 21'
                     ) )
                     to reported-zi_student_view.


 ENDIF.
 ENDLOOP.

  ENDMETHOD.

  METHOD updateCourseDuration.
  READ ENTITIES OF zi_student_view IN LOCAL MODE
  ENTITY zi_student_view
  FIELDS ( Course ) with CORRESPONDING #( keys )
  RESULT DATA(studentsCourse).

  Loop AT Studentscourse INTO DATA(studentCourse).
*  IF studentCourse-Course = 'Computers'.
*   ModIFY ENTITIES OF zi_student_view IN LOCAL MODE
*   ENTITY zi_student_view
*   UPDATE
*   FIELDS ( Courseduration ) WITH VALUE #( ( %tky = studentcourse-%tky Courseduration = 5 ) ).
*  ENDIF.
*
*    IF studentCourse-Course = 'Electronics'.
*  ModIFY ENTITIES OF zi_student_view IN LOCAL MODE
*   ENTITY zi_student_view
*   UPDATE
*   FIELDS ( Courseduration ) WITH VALUE #( ( %tky = studentcourse-%tky Courseduration = 3 ) ).
*  ENDIF.

data(dur) = 0.
case studentCourse-Course.
when 'Computers'.
dur = 5.
when 'Electronics'.
dur = 3.
endcase.

if studentCourse-Courseduration <> dur.
modify entitIES OF zi_student_view IN LOCAL MODE
ENTITY zi_student_view
update fields ( Courseduration )
with value #( (  %tky-%key-Id = studentcourse-%key-Id Courseduration = dur ) ).
endif.


ENDLOOP.


  ENDMETHOD.

  METHOD updateFee.

  READ ENTITIES OF zi_student_view IN LOCAL MODE
    ENTITY zi_student_view
    FIELDS ( Course Fee )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_students).

  loop at lt_students into data(student).

       data(fee) = 500.

    CASE student-Course.
      WHEN 'Electronics'.
       fee += 1000.
      WHEN 'Computers'.
        fee += 500.
      WHEN OTHERS.
       fee += 0.
    ENDCASE.

    if student-Fee <> fee.
    MODIFY ENTITIES OF zi_student_view IN LOCAL MODE
    ENTITY zi_student_view
    UPDATE FIELDS ( Fee )
    WITH VALUE #(
      ( %tky = student-%tky Fee = student-Fee )
    ).
    endif.

  ENDLOOP.



  ENDMETHOD.

ENDCLASS.
