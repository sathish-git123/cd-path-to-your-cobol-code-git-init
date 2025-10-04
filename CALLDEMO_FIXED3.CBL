       # Create a properly formatted fixed-format COBOL file
       cat > CALLDEMO_FIXED.CBL << 'EOF'
             *>**************************************************************
             *> AUTHOR:    DAVE NICOLETTE
             *> DATE:      25 JUN 2015
             *> PURPOSE:   DEMONSTRATE MOCKING OF CALL STATEMENTS.
             *>**************************************************************
              IDENTIFICATION DIVISION.
              PROGRAM-ID. CALLDEMO.
              DATA DIVISION.
              WORKING-STORAGE SECTION.
              77  WS-ALPHA           PIC X.
              77  WS-OMEGA           PIC X.
              77  WS-SUBPROGRAM-NAME PIC X(8).
              PROCEDURE DIVISION.
              MAIN-PARA.
                  PERFORM 1000-BASIC-CALL
                  PERFORM 2000-CLASSIC-CALL
                  PERFORM 3000-DYNAMIC-CALL
                  PERFORM 9999-END
                  GOBACK.
              1000-BASIC-CALL.
                  MOVE 'A' TO WS-ALPHA
                  MOVE 'Z' TO WS-OMEGA
                  CALL 'NOTREALNAME'
                      USING WS-ALPHA WS-OMEGA
                  END-CALL.
              2000-CLASSIC-CALL.
                  MOVE 'A' TO WS-ALPHA
                  MOVE 'Z' TO WS-OMEGA
                  CALL 'NOTREALNAME'
                      USING WS-ALPHA WS-OMEGA
                  END-CALL.
              3000-DYNAMIC-CALL.
                  MOVE 'A' TO WS-ALPHA
                  MOVE 'Z' TO WS-OMEGA
                  MOVE 'NOTREAL' TO WS-SUBPROGRAM-NAME
                  CALL WS-SUBPROGRAM-NAME
                      USING WS-ALPHA WS-OMEGA
                  END-CALL.
              9999-END.
                  DISPLAY "PROGRAM EXECUTED SUCCESSFULLY".
                  STOP RUN.
       EOF

       # Compile and run
       cobc -x CALLDEMO_FIXED.CBL
       ./CALLDEMO_FIXED.exe
