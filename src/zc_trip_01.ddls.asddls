@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Trip Projection view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zc_trip_01
provider contract transactional_query
as projection on zi_trip_01
{
    key TripId,
    Destination,
    StartDate,
    Status,
    /* Associations */
    _Booking : redirected to composition child zc_booking_01
}
