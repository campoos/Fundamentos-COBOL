       IDENTIFICATION DIVISION.
           PROGRAM-ID. contagem-regressiva.
  
       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 CONTADOR    PIC 99 VALUE 10. 
       
       PROCEDURE DIVISION.
       PRINCIPAL.
           PERFORM UNTIL CONTADOR = 0
               DISPLAY CONTADOR
               SUBTRACT 1 FROM CONTADOR
           END-PERFORM.

       STOP RUN.
       END PROGRAM contagem-regressiva.
