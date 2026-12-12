@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Expense Grandchild projection view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity zc_expense_01 
as projection on zi_expense_01
{
    key TripId,
    key BookingId,
    key ExpenseId,
    Description,
    @Semantics.amount.currencyCode: 'Currency'
    Amount,
    Currency,
    /* Associations */
    _Booking : redirected to parent zc_booking_01,
    _Trip : redirected to zc_trip_01
}

