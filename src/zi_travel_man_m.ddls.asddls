@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Managed CDS For Travel'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_Travel_MAN_M
  as select from ztravel_man_m
  composition [0..*] of ZI_BOOKING_MAN_M         as _booking
  association [0..1] to /DMO/I_Agency            as _Agency   on $projection.AgencyId = _Agency.AgencyID
  association [0..1] to /DMO/I_Customer          as _customer on $projection.CustomerId = _customer.CustomerID
  association [1..1] to I_Currency               as _currency on $projection.CurrencyCode = _currency.Currency
  association [0..1] to /DMO/I_Overall_Status_VH as _status   on $projection.Status = _status.OverallStatus
{
  key travel_id       as TravelId,
      agency_id       as AgencyId,
      customer_id     as CustomerId,
      begin_date      as BeginDate,
      end_date        as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee     as BookingFee,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price     as TotalPrice,
      currency_code   as CurrencyCode,
      description     as Description,
      overall_status  as Status,
      created_by      as Createdby,
      created_at      as Createdat,
      last_changed_by as Lastchangedby,
      last_changed_at as Lastchangedat,
      _booking,
      _Agency,
      _customer,
      _currency,
      _status
}
/*
Notes :
123


*/
