       IDENTIFICATION DIVISION.
           PROGRAM-ID. manipulacao-arquivos.

      * Descreve o ambiente exerno que nosso programa vai interagir com
       ENVIRONMENT DIVISION.
      * Sessão de configuração de entrada e saida de arquivos
       INPUT-OUTPUT SECTION.
       
      * Parte onde cadastramos arquivos e como acessa-los
       FILE-CONTROL.
      * SELECT cadastra um nome interno para usarmos no código
      * ASSIGN TO associa ao arquivo em si
      * ORGANIZATION... Cada registro sera armazenado em uma linha
      * e serão processados sequencialmente
           SELECT arquivo-funcionarios
           ASSIGN TO "funcionarios.DATA"
           ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD arquivo-funcionarios.
       01 funcionario.
           05 identificacao    PIC 9(5).
           05 nome             PIC X(20).
           05 cargo            PIC X(20).
           05 departamento     PIC X(20).

       WORKING-STORAGE SECTION.
       01 terminou             PIC X VALUE "n".          
       
       PROCEDURE DIVISION.
       PRINCIPAL.
           OPEN INPUT arquivo-funcionarios
           PERFORM UNTIL terminou = "s"
               READ arquivo-funcionarios
                   AT END
                       MOVE "s" TO terminou
                       DISPLAY "Fim do arquivo."
                   NOT AT END
                       DISPLAY identificacao
                       DISPLAY nome
                       DISPLAY cargo
                       DISPLAY FUNCTION TRIM(departamento)
                       DISPLAY "---------------------------------------"
               END-READ
           END-PERFORM.
           CLOSE arquivo-funcionarios.

       STOP RUN.
       END PROGRAM manipulacao-arquivos.
