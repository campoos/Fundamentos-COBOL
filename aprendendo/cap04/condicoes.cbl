       IDENTIFICATION DIVISION.
           PROGRAM-ID. IF-ELSE.

       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 IDADE             PIC 999.
       01 IDADE-EXIBICAO    PIC ZZ9.
       
       PROCEDURE DIVISION.
       PRINCIPAL.
           DISPLAY "Qual sua idade?".
           ACCEPT IDADE.
      * No COBOL, a gente nao faz variavel1 = variavel2 que nem no JS
      * Usamos a semantica MOVE variavel2 to variavel1
           MOVE IDADE TO IDADE-EXIBICAO
           DISPLAY "Sua idade e " IDADE-EXIBICAO.

           DISPLAY "==================================================".

           IF IDADE < 16
               DISPLAY "voce nao pode votar"
           ELSE 
               IF IDADE >= 16 AND IDADE <= 18
                   DISPLAY "voce pode votar opcionalmente"
               ELSE
                   DISPLAY "voce pode votar"
               END-IF
           END-IF.

       STOP RUN. 
       END PROGRAM IF-ELSE.
       