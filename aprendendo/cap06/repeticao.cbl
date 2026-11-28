       IDENTIFICATION DIVISION.
           PROGRAM-ID. Looping.
       
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 CONTADOR    PIC 9 VALUE 0.
       
       
       PROCEDURE DIVISION.
       PRINCIPAL.
      * PERFORM UNTIL = Faça ante condição ser verdadeira
      * Funciona igual ao WHILE porem ao contrario 
      * WHILE -> Faça enquando condição for TRUE
      * PERFORM UNTIL -> Faça ate a condição se tornar TRUE
           PERFORM UNTIL CONTADOR >= 5
      * ADD 1 TO = contador ++ / contador = contador + 1
               ADD 2 TO CONTADOR
               DISPLAY CONTADOR
           END-PERFORM.

       STOP RUN.
       END PROGRAM Looping.
