@echo off
echo Compiling Java source files...
javac Main.java Student.java Course.java
if errorlevel 1 (
    echo Compilation failed. Check the error messages above.
    pause
    exit /b 1
)
echo.
echo Running program on the JVM...
java Main
echo.
pause
