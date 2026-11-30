       IDENTIFICATION DIVISION.
           PROGRAM-ID. cadastro-arquivos.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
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
       
       PROCEDURE DIVISION.
       PRINCIPAL.
           OPEN EXTEND arquivo-funcionarios.
           MOVE "00001" TO identificacao.
           MOVE "Joao" TO nome.
           MOVE "Desenvolvedor" TO cargo
           MOVE "Tecnologia" TO departamento
           WRITE funcionario.
           CLOSE arquivo-funcionarios.
     
       STOP RUN.
       END PROGRAM cadastro-arquivos.
