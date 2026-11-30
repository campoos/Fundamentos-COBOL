       IDENTIFICATION DIVISION.
           PROGRAM-ID. funcionarios.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT arquivo-funcionarios
           ASSIGN TO "funcionarios.DATA"
           ORGANIZATION IS LINE SEQUENTIAL.

           SELECT arquivo-salarios
           ASSIGN TO "salarios.DATA"
           ORGANIZATION IS LINE SEQUENTIAL.

           SELECT arquivo-departamentos
           ASSIGN TO "departamentos.DATA"
           ORGANIZATION IS LINE SEQUENTIAL.
       
       
       DATA DIVISION.
       FILE SECTION.
       FD arquivo-departamentos.
           01 departamento.
               05 id-departamento    PIC 9(5).
               05 nome               PIC X(40).

       FD arquivo-funcionarios.
           01 funcionario.
               05 id-funcionario     PIC 9(5).  
               05 nome               PIC A(50).
               05 cpf                PIC 9(11).
               05 cargo              PIC A(30).
               05 id-departamento    PIC 9(5).
        
       FD arquivo-salarios.
           01 salario.
               05 id-salario         PIC 9(5).
               05 id-funcionario     PIC 9(5).
               05 valor              PIC 9(7)V99.
               05 data-pagamento     PIC X(10).


       
       WORKING-STORAGE SECTION.
           01 escolha-tabela        PIC 9.
           01 escolha-acao          PIC 9.
           01 terminou              PIC A VALUE "n".
         
       
       PROCEDURE DIVISION.
       PRINCIPAL.
           DISPLAY "Voce quer mexer em qual tabela?".
           DISPLAY "1 - departamentos".
           DISPLAY "2 - funcionarios".
           DISPLAY "3 - salarios".
           ACCEPT escolha-tabela.

           EVALUATE escolha-tabela
               WHEN 1
                   PERFORM DISPLAY-OPCOES
                   EVALUATE escolha-acao
                       WHEN 1
                           PERFORM LEITURA-DEPARTAMENTOS
                       WHEN 2
                           PERFORM ESCRITA-DEPARTAMENTOS
                       WHEN OTHER
                           DISPLAY "Não conheço esta opção."
                   END-EVALUATE

               WHEN 2
                   PERFORM DISPLAY-OPCOES

               WHEN 3
                   PERFORM DISPLAY-OPCOES

               WHEN OTHER
                   DISPLAY "nao reconheco esta opcao. Tente novamente"
         
           END-EVALUATE.




       DISPLAY-OPCOES.
           DISPLAY "Qual das operacoes voce deseja realizar?".
           DISPLAY "1 - Leitura".
           DISPLAY "2 - Escrita".
           ACCEPT escolha-acao.

      *=================================================================
      * DEPARTAMENTOS
       LEITURA-DEPARTAMENTOS.
           OPEN INPUT arquivo-departamentos.
           PERFORM UNTIL terminou = "s"
               READ arquivo-departamentos
                   AT END
                       DISPLAY "Leitura completa!"
                       MOVE "s" TO terminou

                   NOT AT END
                       DISPLAY id-departamento OF departamento
                       DISPLAY nome OF departamento 
                       DISPLAY "---------------------------------------"
               END-READ
           END-PERFORM.
           CLOSE arquivo-departamentos.
           STOP RUN.

       ESCRITA-DEPARTAMENTOS.
           OPEN EXTEND arquivo-departamentos.

           DISPLAY "Qual o ID do departamento?".
           ACCEPT id-departamento OF departamento.

           DISPLAY "Qual o nome do departamento?".
           ACCEPT nome OF departamento.

           WRITE departamento.

           CLOSE arquivo-departamentos.
           
      *=================================================================

       STOP RUN.
       END PROGRAM funcionarios.
