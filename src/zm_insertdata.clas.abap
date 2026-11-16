CLASS zm_insertdata DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zm_insertdata IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DELETE FROM ztravel_man_m.
    DELETE FROM zbooking_man_m.
    DELETE FROM zbooksuppl_man_m.

    INSERT ztravel_man_m FROM (  SELECT *
     FROM /dmo/travel_m ).
    COMMIT WORK.

    INSERT zbooking_man_m FROM (  SELECT *
    FROM /dmo/booking_m ).
    COMMIT WORK.

    INSERT zbooksuppl_man_m FROM (
    SELECT * FROM /dmo/booksuppl_m ).

    COMMIT WORK.

  ENDMETHOD.
ENDCLASS.
