       IDENTIFICATION DIVISION.
           PROGRAM-ID. TESTANDO.
           AUTHOR. João Campos.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 celular.
          05 ddd PIC 9(2).
          05 numero PIC 9(9).
       
       
       PROCEDURE DIVISION.
       PRINCIPAL.
           DISPLAY "Digite seu numero de celular:".
           ACCEPT celular.
           DISPLAY "Seu id do celular é " ddd " e seu celular " numero.

       STOP RUN.
       END PROGRAM TESTANDO.