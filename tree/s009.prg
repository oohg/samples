/*
 * Tree Sample # 9
 * Author: Miguel Ingles <miguelsuizowin@gmail.com>
 * Licensed under The Code Project Open License (CPOL) 1.02
 * See <http://www.codeproject.com/info/cpol10.aspx>
 *
 * This sample shows the colors of the selected node.
 * Without SELCOLOR (left tree) the selected node is painted light blue
 * when the control has the focus and gray when it hasn't, with the
 * FONTCOLOR text (like the selected row of GRID). Before, it was painted
 * BLUE (0,0,255) with black text, hard to read.
 * With SELCOLOR (right tree) it's painted as before.
 * Click the nodes of both trees and the textbox to see the colors with
 * and without focus.
 *
 * Visit us at https://github.com/oohg/samples
 */

#include "oohg.ch"

FUNCTION Main()

   DEFINE WINDOW Form_1 ;
      AT 0, 0 ;
      WIDTH 520 ;
      HEIGHT 360 ;
      TITLE "Tree: colors of the selected node" ;
      MAIN

      @ 10, 10 LABEL Lbl_1 VALUE "Default colors" WIDTH 230
      @ 10, 260 LABEL Lbl_2 VALUE "SELCOLOR { 255, 200, 0 }" WIDTH 230

      DEFINE TREE Tree_1 AT 35, 10 WIDTH 230 HEIGHT 240 VALUE 1
         Tree_Nodes()
      END TREE

      DEFINE TREE Tree_2 AT 35, 260 WIDTH 230 HEIGHT 240 VALUE 1 SELCOLOR { 255, 200, 0 }
         Tree_Nodes()
      END TREE

      @ 285, 10 TEXTBOX Txt_1 VALUE "Click here to remove the focus" WIDTH 230
   END WINDOW

   CENTER WINDOW Form_1
   ACTIVATE WINDOW Form_1

   RETURN NIL

STATIC FUNCTION Tree_Nodes()

   NODE "Companies"
      TREEITEM "Data"
   END NODE
   NODE "Employees"
      TREEITEM "Add, edit and delete"
      NODE "Basic tables"
         TREEITEM "Departments"
         TREEITEM "Categories"
      END NODE
   END NODE
   NODE "Reports"
      TREEITEM "Payroll"
   END NODE

   RETURN NIL

/*
 * EOF
 */
