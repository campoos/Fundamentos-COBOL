       IDENTIFICATION DIVISION.
           PROGRAM-ID. COMO-VAI.
           AUTHOR. Joao Campos.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
      *Sessao para armazenar variaveis que vao ser utilizadas no 
      *programa, sao disponiveis apenas durante a execucao do programa
      *Existem outros tipos de storage, mas ainda nao vi sobre
       WORKING-STORAGE SECTION.
       
       01 NOME  PIC A(20).

      *Os numeros indicam subornicao, a gente por padrao comeca no 01, e
      *desce o numero conforme necessario, os com 05, pertencem ao 
      *numero encima dele com valor menor mais proximo, no caso 
      *A descida do numero nao precisa ser sequencial
      *posso fazer, 01, 03, 10, o importante é que tenha hierarquia
      *DATA-ATUAL COM 01   

      *PIC é um prefixo que define que voce vai tipar aquela variavel

      *Alguns tipos para decorar:
      *A -> Digita valores de A a Z
      *9 -> Valores de 0 a 9
      *X -> Aceita qualquer caractere
      *...(00) -> Quantidade de caracteres reservadas aquele tipo
      *Se eu simplesmente coloco 9, so vou poder digitar um numero
      *Se eu simplesmente coloco A, so pode uma unidade de letra
      *Consigo colocar A(20)9(20)
      *- 20 letras nas primeiras 20 posições
      *- 20 numeros nas 20 ultimas posições

       01 DATA-ATUAL.
          05 ANO-ATUAL PIC 9(004).
          05 MES-ATUAL PIC 9(002).
          05 DIA-ATUAL PIC 9(002).
      *Tambem pode usar PIC 9(4) -> 4 = 04 = 004
       
       PROCEDURE DIVISION.
       PRINCIPAL.
      *Display é usado como o console.log(), accept como input()
           DISPLAY "Entre com seu nome: ".
           ACCEPT NOME.
           ACCEPT DATA-ATUAL FROM DATE YYYYMMDD.

           DISPLAY "Bem vindo " NOME.
           DISPLAY "Sabia que hoje é" DIA-ATUAL "/" MES-ATUAL "/" 
            ANO-ATUAL.
       
       STOP RUN.
       END PROGRAM COMO-VAI.
