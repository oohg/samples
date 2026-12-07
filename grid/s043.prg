/*
 * Grid Sample # 43
 * Author: Miguel Ingles <miguelsuizowin@gmail.com>
 * Licensed under The Code Project Open License (CPOL) 1.02
 * See <http://www.codeproject.com/info/cpol10.aspx>
 *
 * This sample shows that, while a cell is being edited in place, a
 * click outside the cell (in another control of the window, or in
 * another window of the application) cancels the edition like Esc:
 * the value is not saved and the column's VALID is not evaluated.
 * Enter saves the value, as usual.
 * Before, the cell was not closed and only a beep was heard (under
 * Windows and Wine).
 *
 * Visit us at https://github.com/oohg/samples
 */

#include "oohg.ch"

FUNCTION Main()

   LOCAL i, aRows := {}

   FOR i := 1 TO 20
      AAdd( aRows, { StrZero( i, 4 ), "Customer " + LTrim( Str( i ) ), "City " + LTrim( Str( i ) ) } )
   NEXT i

   DEFINE WINDOW Form_1 ;
      AT 0, 0 ;
      WIDTH 520 ;
      HEIGHT 420 ;
      TITLE "Grid: click outside the cell cancels the edition" ;
      MAIN

      @ 10, 10 LABEL Lbl_Help ;
         VALUE "Double click a cell (or press Enter) to edit it, then click outside the cell." ;
         WIDTH 490

      @ 35, 10 GRID Grid_1 ;
         WIDTH 490 ;
         HEIGHT 260 ;
         HEADERS { "Code", "Name", "City" } ;
         WIDTHS { 70, 200, 190 } ;
         ITEMS aRows ;
         VALUE 1 ;
         EDIT INPLACE ;
         VALID { NIL, { || Grid_ValidName() }, NIL } ;
         ON EDITCELLEND Form_1.Lbl_Last.Value := "Last edition: saved" ;
         ON ABORTEDIT Form_1.Lbl_Last.Value := "Last edition: cancelled"

      @ 305, 10 LABEL Lbl_Last ;
         VALUE "Last edition: none" ;
         WIDTH 300

      @ 335, 10 TEXTBOX Txt_1 ;
         VALUE "Click here while editing" ;
         WIDTH 250

      @ 335, 280 BUTTON Btn_1 ;
         CAPTION "Or click here" ;
         WIDTH 120 ;
         ACTION MsgInfo( "Button clicked" )
   END WINDOW

   CENTER WINDOW Form_1
   ACTIVATE WINDOW Form_1

   RETURN NIL

/*
 * The name can't be empty. When the edition is cancelled by a click
 * outside the cell this function is not called.
 */
STATIC FUNCTION Grid_ValidName()

   IF Empty( This.CellValue )
      MsgStop( "The name can't be empty." )
      RETURN .F.
   ENDIF

   RETURN .T.

/*
 * EOF
 */
