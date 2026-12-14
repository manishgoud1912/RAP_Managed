@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface For Booking Managed'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BOOKING_MAN_M
  as select from zbooking_man_m
  association        to parent ZI_Travel_MAN_M   as _travel        on  $projection.TravelId = _travel.TravelId
  composition [0..*] of ZI_BOOKSUPPL_MAN_M       as _booksuppl
  association [1..1] to /DMO/I_Carrier           as _carrier       on  $projection.CarrierId = _carrier.AirlineID
  association [1..1] to /DMO/I_Customer          as _customer      on  $projection.CustomerId = _customer.CustomerID
  association [1..1] to /DMO/I_Connection        as _connection    on  $projection.CarrierId    = _connection.AirlineID
                                                                   and $projection.ConnectionId = _connection.ConnectionID
  association [1..1] to /DMO/I_Booking_Status_VH as _bookingstatus on  $projection.BookingStatus = _bookingstatus.BookingStatus
{
  key travel_id       as TravelId,
  key booking_id      as BookingId,
      booking_date    as BookingDate,
      customer_id     as CustomerId,
      carrier_id      as CarrierId,
      connection_id   as ConnectionId,
      flight_date     as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      flight_price    as FlightPrice,
      currency_code   as CurrencyCode,
      booking_status  as BookingStatus,
      last_changed_at as LastChangedAt,
      _travel,
      _booksuppl,
      _carrier,
      _customer,
      _connection,
      _bookingstatus
}
/*
Notes:
1. Association to /DMO/I_CARRIER to get carrier name for our carrier id.
2. Association to /DMO/I_CUSTOMER to get customer name for our Customer id.
3. Association to /DMO/I_connection to get connection name for our connection id.
4. Association to /DMO/I_Booking_Status_VH to get status help for our Booking status.

*/
