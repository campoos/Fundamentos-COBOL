       IDENTIFICATION DIVISION.
           PROGRAM-ID. calculadora-persistente.

       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 numero-1    PIC 9(18)V99.
       01 numero-2    PIC 9(18)V99.
       01 resultado   PIC Z(17)9.99.
       01 operacao    PIC X.
       01 continuar   PIC X VALUE "s".

       PROCEDURE DIVISION.
           PERFORM UNTIL continuar = "n"
           DISPLAY "Digite o primeiro numero:"
           ACCEPT numero-1
           DISPLAY "Digite o segundo numero: "
           ACCEPT numero-2

           DISPLAY "Qual vai ser a operação?"
           DISPLAY "1 - Adição"
           DISPLAY "2 - Subtração"
           DISPLAY "3 - Multiplicação"
           DISPLAY "4 - Divisão"

           ACCEPT operacao

           EVALUATE operacao
               WHEN "1"
                   COMPUTE resultado = (numero-1 + numero-2)
                   DISPLAY "resultado: " FUNCTION TRIM (resultado)
               WHEN "2"
                   COMPUTE resultado = (numero-1 - numero-2)
                   DISPLAY "resultado: " FUNCTION TRIM (resultado)
               WHEN "3"
                   COMPUTE resultado = (numero-1 * numero-2)
                   DISPLAY "resultado: " FUNCTION TRIM (resultado)
               WHEN "4"
                   IF numero-2 = 0
                       DISPLAY "Não da pra dividir por 0."
                   ELSE
                       COMPUTE resultado = (numero-1 / numero-2)
                       DISPLAY "resultado: " FUNCTION TRIM(resultado)
                   END-IF
               WHEN OTHER
                   DISPLAY "Não entendi a operação, tente novamente"
           END-EVALUATE
           DISPLAY "Quer continuar? (s/n)"
           ACCEPT continuar
           END-PERFORM.

       STOP RUN.
       END PROGRAM calculadora-persistente.   
