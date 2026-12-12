CLASS zcl_insert_trip_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_insert_trip_data IMPLEMENTATION.
    METHOD if_oo_adt_classrun~main.
            DATA lt_trips TYPE STANDARD TABLE OF ztrip_tab_01.
    lt_trips = VALUE #(
      ( trip_id = 'TRIP01' destination = 'Goa Beach Retreat'     start_date = '20261215' status = 'Confirmed' )
      ( trip_id = 'TRIP02' destination = 'Manali Mountain Trek'  start_date = '20270110' status = 'Planned'   )
    ).
    MODIFY ztrip_tab_01 FROM TABLE @lt_trips.

    " 3. Insert Child Bookings (under TRIP01 & TRIP02)
    DATA lt_bookings TYPE STANDARD TABLE OF zbooking_tab_01.
    lt_bookings = VALUE #(
      ( trip_id = 'TRIP01' booking_id = 'BK01' carrier_name = 'IndiGo Flight'    booking_date = '20261201' )
      ( trip_id = 'TRIP01' booking_id = 'BK02' carrier_name = 'Taj Resort Goa'   booking_date = '20261202' )
      ( trip_id = 'TRIP02' booking_id = 'BK03' carrier_name = 'Volvo Sleeper'    booking_date = '20261205' )
    ).
    MODIFY zbooking_tab_01 FROM TABLE @lt_bookings.

    " 4. Insert Grandchild Expenses (under BK01, BK02 & BK03)
    DATA lt_expenses TYPE STANDARD TABLE OF zexpense_tab_01.
    lt_expenses = VALUE #(
      ( trip_id = 'TRIP01' booking_id = 'BK01' expense_id = 'EXP01' description = 'Flight Ticket'     amount = '6500.00'  currency = 'INR' )
      ( trip_id = 'TRIP01' booking_id = 'BK01' expense_id = 'EXP02' description = 'Airport Cab'       amount = '1200.00'  currency = 'INR' )
      ( trip_id = 'TRIP01' booking_id = 'BK02' expense_id = 'EXP03' description = '2 Nights Stay'     amount = '18000.00' currency = 'INR' )
      ( trip_id = 'TRIP02' booking_id = 'BK03' expense_id = 'EXP04' description = 'Bus Seat Booking'  amount = '2400.00'  currency = 'INR' )
    ).
    MODIFY zexpense_tab_01 FROM TABLE @lt_expenses.

    out->write( 'All 3 tables populated successfully!' ).
    ENDMETHOD.
ENDCLASS.
