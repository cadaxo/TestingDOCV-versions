*&---------------------------------------------------------------------*
*& Report zchange_docv
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zchange_docv.

DATA ls_head TYPE thead.
DATA lt_line TYPE TABLE OF tline.

CALL FUNCTION 'DOCU_READ'
  EXPORTING id = 'DT'
            langu = sy-langu
            object = 'ZDOCV_TEST2'
            typ = 'E'
            version = '0001'
  IMPORTING head = ls_head
  TABLES    line = lt_line.

ls_head-tdversion = '0002'.

CALL FUNCTION 'DOCU_UPDATE'
  EXPORTING head = ls_head
            state = 'A'
            typ = 'E'
            version = '0002'
  TABLES    line = lt_line.


IF 1 = 2.
ENDIF.
