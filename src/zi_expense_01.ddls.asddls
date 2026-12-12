@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Expense Grandchild interface view'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_expense_01 as select from zexpense_tab_01
association to parent ZI_BOOKING_01 as _Booking
    on  $projection.TripId    = _Booking.TripId
    and $projection.BookingId = _Booking.BookingId
  association [1..1] to ZI_TRIP_01 as _Trip
    on $projection.TripId = _Trip.TripId
{
    key trip_id     as TripId,
    key booking_id  as BookingId,
    key expense_id  as ExpenseId,
      description as Description,
      @Semantics.amount.currencyCode: 'Currency'
      amount      as Amount,
      currency    as Currency,

      _Booking,
      _Trip
}
