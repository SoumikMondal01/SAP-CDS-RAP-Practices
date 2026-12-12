@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'booking child projection view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity zc_booking_01 
as projection on zi_booking_01
{
    key TripId,
    key BookingId,
    CarrierName,
    BookingDate,
    /* Associations */
    _Expense : redirected to composition child zc_expense_01,
    _Trip : redirected to parent zc_trip_01
}
