REPORT z_customer_basic_alv.

TABLES: kna1.

* Type Declaration
TYPES: BEGIN OF ty_customer,
         kunnr TYPE kna1-kunnr,
         name1 TYPE kna1-name1,
         land1 TYPE kna1-land1,
       END OF ty_customer.

DATA: it_customer TYPE TABLE OF ty_customer.

* Selection Screen
PARAMETERS: p_land TYPE kna1-land1.

* Fetch Data
START-OF-SELECTION.

  SELECT kunnr name1 land1
    INTO TABLE it_customer
    FROM kna1
    WHERE land1 = p_land.

* ALV Display
DATA: lo_alv TYPE REF TO cl_salv_table.

IF it_customer IS NOT INITIAL.

  cl_salv_table=>factory(
    IMPORTING r_salv_table = lo_alv
    CHANGING  t_table      = it_customer ).

  lo_alv->get_columns( )->set_optimize( abap_true ).
  lo_alv->display( ).

ELSE.
  WRITE: 'No data found'.
ENDIF.