       IDENTIFICATION DIVISION.
       PROGRAM-ID. COPYTEST.
       AUTHOR. PROGRAMMER.
       DATE-WRITTEN. JANUARY 2026.
      *
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-370.
       OBJECT-COMPUTER. IBM-370.
      *
       DATA DIVISION.
       WORKING-STORAGE SECTION.
      * USE THE COPYBOOK
       01  EMPLOYEE-RECORD COPY EMPREC.
      *
       01  DISPLAY-LINE.
           05  FILLER               PIC X(10) VALUE 'EMP ID:   '.
           05  DISP-ID              PIC 9(5).
           05  FILLER               PIC X(3) VALUE SPACES.
           05  FILLER               PIC X(10) VALUE 'NAME:     '.
           05  DISP-NAME            PIC X(30).
      *
       PROCEDURE DIVISION.
       MAIN-LOGIC.
      * POPULATE THE EMPLOYEE RECORD
           MOVE 12345 TO EMP-ID.
           MOVE 'JOHN DOE' TO EMP-NAME.
           MOVE 'SALES' TO EMP-DEPT.
           MOVE 45000.00 TO EMP-SALARY.
      *
      * DISPLAY THE RESULTS
           MOVE EMP-ID TO DISP-ID.
           MOVE EMP-NAME TO DISP-NAME.
           DISPLAY 'EMPLOYEE INFORMATION:'.
           DISPLAY DISPLAY-LINE.
           DISPLAY 'DEPARTMENT: ' EMP-DEPT.
           DISPLAY 'SALARY: ' EMP-SALARY.
      *
           STOP RUN.