@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Trrip root interface view'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zi_trip_01 as select from ztrip_tab_01
composition [0..*] of zi_booking_01 as _Booking
{
    key trip_id     as TripId,
      destination as Destination,
      start_date  as StartDate,
      status      as Status,

      _Booking
}
