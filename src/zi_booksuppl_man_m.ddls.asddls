@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface For Booking Supply Managed'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BOOKSUPPL_MAN_M
  as select from zbooksuppl_man_m
  association        to parent ZI_BOOKING_MAN_M as _booking        on  $projection.TravelId  = _booking.TravelId
                                                                   and $projection.BookingId = _booking.BookingId
  association [1..1] to ZI_Travel_MAN_M         as _travel         on  $projection.TravelId = _travel.TravelId
  association [1..1] to /DMO/I_Supplement       as _Supplement     on  $projection.SupplementId = _Supplement.SupplementID
  association [1..*] to /DMO/I_SupplementText   as _SupplementText on  $projection.SupplementId = _SupplementText.SupplementID
{
  key travel_id             as TravelId,
  key booking_id            as BookingId,
  key booking_supplement_id as BookingSupplementId,
      supplement_id         as SupplementId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price                 as Price,
      currency_code         as CurrencyCode,
      last_changed_at       as LastChangedAt,
      _travel,
      _booking,
      _Supplement,
      _SupplementText

}
