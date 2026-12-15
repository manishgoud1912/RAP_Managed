@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for Booking'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_BOOKING_MAN_M
  as projection on ZI_BOOKING_MAN_M
{
  key TravelId,
  key BookingId,
      BookingDate,
      CustomerId,
      CarrierId,
      ConnectionId,
      FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      FlightPrice,
      CurrencyCode,
      BookingStatus,
      LastChangedAt,
      /* Associations */
      _bookingstatus,
      _booksuppl : redirected to composition child ZC_BOOKSUPPL_MAN_M,
      _carrier,
      _connection,
      _customer,
      _travel    : redirected to parent ZC_TRAVEL_MAN_M
}
