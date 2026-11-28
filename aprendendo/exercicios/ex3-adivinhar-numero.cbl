       IDENTIFICATION DIVISION.
           PROGRAM-ID. jogo-adivinhacao.

       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 contador    PIC 9(4) VALUE 0.
       01 numero      PIC 9(3) VALUE 37.
       01 chute       PIC 9(3).
       01 acertou     PIC X VALUE "n".
       
       PROCEDURE DIVISION.
           DISPLAY "Bem vindo ao jogo de adivinhação!"

           PERFORM UNTIL acertou = "s"
               DISPLAY "Chute um número:"
               ACCEPT chute
               ADD 1 TO contador

               IF chute = numero
                   DISPLAY "Acertou!!!, era " numero "mesmo"
                   DISPLAY "Tu acertou em" contador "tentativas"
                   MOVE "s" TO acertou
               ELSE 
                   IF chute < numero
                       DISPLAY "O numero é maior que" chute
                   ELSE 
                       DISPLAY "O numero é menor que" chute
                   END-IF
               END-IF
           END-PERFORM.


       STOP RUN.
       END PROGRAM jogo-adivinhacao.
