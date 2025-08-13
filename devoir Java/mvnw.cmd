@ECHO OFF
@REM ----------------------------------------------------------------------------
@REM Licensed to the Apache Software Foundation (ASF) under one
@REM or more contributor license agreements.  See the NOTICE file
@REM distributed with this work for additional information
@REM regarding copyright ownership.  The ASF licenses this file
@REM to you under the Apache License, Version 2.0 (the
@REM "License"); you may not use this file except in compliance
@REM with the License.  You may obtain a copy of the License at
@REM
@REM    https://www.apache.org/licenses/LICENSE-2.0
@REM
@REM Unless required by applicable law or agreed to in writing,
@REM software distributed under the License is distributed on an
@REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
@REM KIND, either express or implied.  See the License for the
@REM specific language governing permissions and limitations
@REM under the License.
@REM ----------------------------------------------------------------------------

@REM ----------------------------------------------------------------------------
@REM Apache Maven Wrapper startup batch script, version 3.2.0
@REM ----------------------------------------------------------------------------

@IF "%__MVNW_ARG0_NAME__%"=="" (SET __MVNW_ARG0_NAME__=%~nx0)
@SET __MVNW_CMD__=0
@SET __MVNW_ERROR__=

@REM set %HOME% to equivalent of $HOME
IF "%HOME%"=="" (SET "HOME=%HOMEDRIVE%%HOMEPATH%")

@REM Execute a user defined script before this one
IF NOT "%MAVEN_WRAPPER_STARTUP_DELAY%"=="" (PING 127.0.0.1 -n %MAVEN_WRAPPER_STARTUP_DELAY% >NUL)
IF EXIST "%HOME%\mvnw.cmd.pre" CALL "%HOME%\mvnw.cmd.pre" %*
IF EXIST "%HOME%\mvnw.cmd.pre.bat" CALL "%HOME%\mvnw.cmd.pre.bat" %*
IF EXIST "%USERPROFILE%\mvnw.cmd.pre" CALL "%USERPROFILE%\mvnw.cmd.pre" %*
IF EXIST "%USERPROFILE%\mvnw.cmd.pre.bat" CALL "%USERPROFILE%\mvnw.cmd.pre.bat" %*
IF EXIST ".mvn\mvnw.cmd.pre" CALL ".mvn\mvnw.cmd.pre" %*
IF EXIST ".mvn\mvnw.cmd.pre.bat" CALL ".mvn\mvnw.cmd.pre.bat" %*

@SET MAVEN_CMD_LINE_ARGS=%*

@REM set %JAVA_EXE% to JAVA_HOME if set, otherwise try to use java from PATH
SET JAVA_EXE=
IF NOT "%JAVA_HOME%"=="" GOTO findJavaFromJavaHome

SET "JAVA_EXE=java.exe"
%JAVA_EXE% -version >NUL 2>&1
IF %ERRORLEVEL% EQU 0 GOTO execute

ECHO.
ECHO The Java Runtime could not be found. Please make sure that you are running this script with a JDK
ECHO or a JRE when you only want to execute some plugins. Installing Java or defining JAVA_HOME may fix
ECHO the problem.
ECHO.
ECHO You can find more information about installing Java at:
ECHO     https://adoptium.net/
ECHO.
EXIT /B 1

:findJavaFromJavaHome
SET "JAVA_HOME=%JAVA_HOME%"
SET JAVA_EXE="%JAVA_HOME%\bin\java.exe"

IF EXIST %JAVA_EXE% GOTO execute

ECHO.
ECHO The java executable could not be found in JAVA_HOME or PATH. Check your Java installation.
ECHO.
EXIT /B 1

:execute
SET WRAPPER_JAR=".mvn\wrapper\maven-wrapper.jar"
SET WRAPPER_LAUNCHER=org.apache.maven.wrapper.MavenWrapperMain

IF EXIST %WRAPPER_JAR% (
  REM jar exists
) ELSE (
  ECHO Couldn't find %WRAPPER_JAR%, downloading it ...
  POWERSHELL -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; (New-Object System.Net.WebClient).DownloadFile('https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar', '.mvn/wrapper/maven-wrapper.jar')"
)

SET WRAPPER_PROPERTIES=".mvn\wrapper\maven-wrapper.properties"
IF EXIST %WRAPPER_PROPERTIES% (
  REM properties exists
) ELSE (
  ECHO Creating %WRAPPER_PROPERTIES%
  ECHO distributionUrl=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.6/apache-maven-3.9.6-bin.zip>%WRAPPER_PROPERTIES%
  ECHO wrapperUrl=https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar>>%WRAPPER_PROPERTIES%
)

SET WRAPPER_LAUNCHER=org.apache.maven.wrapper.MavenWrapperMain

"%JAVA_EXE%" %JVM_CONFIG_MAVEN_PROPS% %MAVEN_OPTS% %MAVEN_DEBUG_OPTS% -classpath %WRAPPER_JAR% %WRAPPER_LAUNCHER% %MAVEN_CMD_LINE_ARGS%
SET __MVNW_ERROR__=%ERRORLEVEL%

IF NOT "%MAVEN_SKIP_RC%"=="" GOTO end
@REM check for post script, once with legacy .bat ending and once with .cmd ending
IF EXIST "%HOME%\mvnw.cmd.post" CALL "%HOME%\mvnw.cmd.post" %*
IF EXIST "%HOME%\mvnw.cmd.post.bat" CALL "%HOME%\mvnw.cmd.post.bat" %*
IF EXIST "%USERPROFILE%\mvnw.cmd.post" CALL "%USERPROFILE%\mvnw.cmd.post" %*
IF EXIST "%USERPROFILE%\mvnw.cmd.post.bat" CALL "%USERPROFILE%\mvnw.cmd.post.bat" %*
IF EXIST ".mvn\mvnw.cmd.post" CALL ".mvn\mvnw.cmd.post" %*
IF EXIST ".mvn\mvnw.cmd.post.bat" CALL ".mvn\mvnw.cmd.post.bat" %*

:end
@IF %__MVNW_ERROR__% NEQ 0 EXIT /B %__MVNW_ERROR__%
@SET __MVNW_CMD__=
@SET __MVNW_ERROR__=

