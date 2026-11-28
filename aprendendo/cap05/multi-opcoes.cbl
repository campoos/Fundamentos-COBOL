       IDENTIFICATION DIVISION.
           PROGRAM-ID. dias-semana.

       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 DIA    PIC XX.
       
       PROCEDURE DIVISION.
           DISPLAY "DIGITE O DIA DA SEMANA".
           ACCEPT DIA.

           EVALUATE DIA
               WHEN "1" WHEN "DO"
                   DISPLAY "É Domingo!"
               WHEN "2" WHEN "SE"
                   DISPLAY "É Segunda!"
               WHEN "3" WHEN "TE"
                   DISPLAY "É Terça!"
               WHEN "4" WHEN "QA"
                   DISPLAY "É Quarta!"
               WHEN "5" "QI"
                   DISPLAY "É Quinta!"
               WHEN "6" "SX"
                   DISPLAY "É Sexta!"
               WHEN "7" "SA"
                   DISPLAY "É Sábado!"
               WHEN OTHER
                   DISPLAY "Não reconheço o número do dia da semana"
           END-EVALUATE.

       STOP RUN.
       END PROGRAM dias-semana.
