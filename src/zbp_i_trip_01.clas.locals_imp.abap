CLASS lhc_zi_expense_01 DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS validateAmount FOR VALIDATE ON SAVE
      keys FOR zi_expense_01~validateAmount.

ENDCLASS.

CLASS lhc_zi_expense_01 IMPLEMENTATION.

  METHOD validateAmount.
    " 1. Read the Expense Amount(s) being saved
    READ ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY zi_expense_01
        FIELDS ( Amount ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_expenses).

      " 2. Check each expense: if Amount <= 0, block save & report error to Fiori!
    LOOP AT lt_expenses INTO DATA(ls_expense).
      IF ls_expense-Amount <= 0.

        " A. Tell RAP which record failed so the database save is aborted
        APPEND VALUE #( %tky = ls_expense-%tky ) TO failed-zi_expense_01.

        " B. Send a red error message banner to Fiori (and highlight the Amount field!)
        APPEND VALUE #(
          %tky            = ls_expense-%tky
          %msg            = new_message_with_text(
                              severity = if_abap_behv_message=>severity-error
                              text     = 'Expense amount must be greater than zero!' )
          %element-Amount = if_abap_behv=>mk-on
        ) TO reported-zi_expense_01.

      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_Trip DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS confirmTrip FOR MODIFY
       keys FOR ACTION Trip~confirmTrip RESULT result.
    METHODS cancelTrip FOR MODIFY
      keys FOR ACTION Trip~cancelTrip RESULT result.
    METHODS setDefaultStatus FOR DETERMINE ON MODIFY
      keys FOR Trip~setDefaultStatus.

ENDCLASS.

CLASS lhc_Trip IMPLEMENTATION.

  METHOD confirmTrip.
  " 1. Read the selected Trip(s) using EML (Entity Manipulation Language)
    READ ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY Trip
        FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_trips).

      " 2. Update Status to 'Confirmed' using EML
    MODIFY ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY Trip
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls_trip IN lt_trips
                      ( %tky   = ls_trip-%tky
                        Status = 'Confirmed' ) ).

      " 3. Read the updated records back so Fiori UI refreshes automatically!
    READ ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY Trip
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_updated_trips).

      result = VALUE #( FOR ls_upd IN lt_updated_trips
                      ( %tky   = ls_upd-%tky
                        %param = ls_upd ) ).
  ENDMETHOD.

  METHOD cancelTrip.
    " 1. Read the selected Trip(s) using EML (Entity Manipulation Language)
    READ ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY Trip
        FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_trips).

      " 2. Update Status to 'Confirmed' using EML
    MODIFY ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY Trip
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls_trip IN lt_trips
                      ( %tky   = ls_trip-%tky
                        Status = 'Cancelled' ) ).

      " 3. Read the updated records back so Fiori UI refreshes automatically!
    READ ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY Trip
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_updated_trips).

      result = VALUE #( FOR ls_upd IN lt_updated_trips
                      ( %tky   = ls_upd-%tky
                        %param = ls_upd ) ).
  ENDMETHOD.

  METHOD setDefaultStatus.
  " 1. Read the newly created Trip(s)
    READ ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY Trip
        FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_trips).

    " 2. Keep only rows where Status is still blank
    DELETE lt_trips WHERE Status IS NOT INITIAL.
    CHECK lt_trips IS NOT INITIAL.

    " 3. Automatically set Status = 'Planned' using EML
    MODIFY ENTITIES OF zi_trip_01 IN LOCAL MODE
      ENTITY Trip
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls_trip IN lt_trips
                      ( %tky   = ls_trip-%tky
                        Status = 'Planned' ) ).
  ENDMETHOD.

ENDCLASS.
