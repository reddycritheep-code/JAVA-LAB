@echo off
echo Compiling BankAccount practical...
javac BankAccount.java BankAccountTest.java
if errorlevel 1 (
    echo Compilation failed. Check the errors above.
    pause
    exit /b 1
)
echo.
echo Running test cases...
java BankAccountTest
echo.
pause
