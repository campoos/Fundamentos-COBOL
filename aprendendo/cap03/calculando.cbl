       IDENTIFICATION DIVISION.
           PROGRAM-ID. IMC.

       ENVIRONMENT DIVISION.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       
      *o V representa a posicao de um . separador de decimal:
      * 9V99 -> 0.00, 999V99 -> 000.00
      *tambem posso usar 9(3)V9(2) no lugar de 999V99 Da no mesmo
       01 ALTURA   PIC 9V99.
       01 PESO     PIC 999.
      *o Z serve para suprimir 0 a esquerda, a quantidade reflete a 
      *quantidade de 0s a esquerda que ele pode excluir
      *ele so tira 0:
      *02.5 vira 2.5, 20.7 continua 20.7
       01 IMC      PIC Z9.9.
       
       PROCEDURE DIVISION.
       PRINCIPAL.
           DISPLAY "Entre com sua altura em Metros: ".
           ACCEPT ALTURA.
           DISPLAY "Entre com seu peso em Kilos: ".
           ACCEPT PESO.

      *Operação utilizada para calculo, posso usar ADD, mas o COMPUTE
      *Faz o trabalho das 4 operações ja de uma vez
           
           COMPUTE IMC = PESO / (ALTURA ** 2).

           DISPLAY "Seu IMC é " IMC.

       STOP RUN.
       END PROGRAM IMC.
