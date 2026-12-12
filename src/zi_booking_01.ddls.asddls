@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking child interface view'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_booking_01 as select from zbooking_tab_01
association to parent ZI_TRIP_01 as _Trip
    on $projection.TripId = _Trip.TripId
  composition [0..*] of ZI_EXPENSE_01 as _Expense
{
    key trip_id      as TripId,
    key booking_id   as BookingId,
      carrier_name as CarrierName,
      booking_date as BookingDate,

      _Trip,
      _Expense
}
