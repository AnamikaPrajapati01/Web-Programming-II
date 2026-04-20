@echo off
set "CATALINA_HOME=C:\Users\Dell\Downloads\apache-tomcat-10.1.52-windows-x64\apache-tomcat-10.1.52"

call mvn clean package
if %ERRORLEVEL% neq 0 (
    echo Build failed!
    pause
    exit /b 1
)

copy /Y "target\SpringMvcHelloWorld.war" "%CATALINA_HOME%\webapps\SpringMvcHelloWorld.war"

call "%CATALINA_HOME%\bin\catalina.bat" run
