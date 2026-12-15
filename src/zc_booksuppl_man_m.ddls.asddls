@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for Booking Supplyment'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_BOOKSUPPL_MAN_M
  as projection on ZI_BOOKSUPPL_MAN_M
{
  key TravelId,
  key BookingId,
  key BookingSupplementId,
      SupplementId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      Price,
      CurrencyCode,
      LastChangedAt,
      /* Associations */
      _travel  : redirected to ZC_TRAVEL_MAN_M,
      _booking : redirected to parent ZC_BOOKING_MAN_M,
      _Supplement,
      _SupplementText
}
