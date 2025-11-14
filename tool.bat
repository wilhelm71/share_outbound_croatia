
@echo off
setlocal

set "TOOLDIR=C:\local\dev\tools\bin\"

:: If no arguments are passed, list the TOOLDIR contents
if "%~1"=="" (
    echo Listing tools in %TOOLDIR%:
    type %TOOLDIR%\tools.txt
    goto :eof
)

:: Extract the first argument as the tool name
set "TOOL=%TOOLDIR%\%1.mjs"
shift
node %TOOL% %1 %2 %3 %4 %5