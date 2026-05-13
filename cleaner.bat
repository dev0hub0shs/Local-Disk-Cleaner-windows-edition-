@echo off
chcp 65001 >nul
color 5


echo.
echo.

echo   ██████╗██╗     ███████╗ █████╗ ███╗   ██╗███████╗██████╗ 
echo  ██╔════╝██║     ██╔════╝██╔══██╗████╗  ██║██╔════╝██╔══██╗
echo  ██║     ██║     █████╗  ███████║██╔██╗ ██║█████╗  ██████╔╝
echo  ██║     ██║     ██╔══╝  ██╔══██║██║╚██╗██║██╔══╝  ██╔══██╗
echo  ╚██████╗███████╗███████╗██║  ██║██║ ╚████║███████╗██║  ██║
echo   ╚═════╝╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝

echo.
echo. 

echo.
echo ╔════ [1] TEMP Cleaner
echo  ║═════ [2] clean downloads folder
echo   ║═════ [3] clean recycle bin
echo    ╚═════ [4] Browser Cache Cleaner (basic)
echo     ║═════ [5] Deep Clean (TEMP, Downloads, Recycle Bin)
echo      ╚═════ [6] Exit
echo.

set /p option= ENTER THE NUMBER OF THE OPTION YOU WANT TO EXECUTE:

if "%option%"=="1" (
    echo Cleaning TEMP...

    del /s /q "%TEMP%\*" 2>nul
    del /s /q "C:\Windows\Temp\*" 2>nul

    echo TEMP cleaned.
)

else if "%option%"=="2" (
    echo Cleaning Downloads...

    del /s /q "%USERPROFILE%\Downloads\*" 2>nul

    echo Downloads cleaned.
)

else if "%option%"=="3" (
    echo Cleaning Recycle Bin...

    rd /s /q C:\$Recycle.Bin 2>nul

    echo Recycle Bin cleaned.
)

else if "%option%"=="4" (
    echo Cleaning browser caches (basic)...

    del /s /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache\*" 2>nul
    del /s /q "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache\*" 2>nul
    del /s /q "%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*\cache2\*" 2>nul

    echo Browser cache cleaned.
)

else if "%option%"=="5" (
    echo Deep cleaning...

    del /s /q "%TEMP%\*" 2>nul
    del /s /q "%USERPROFILE%\Downloads\*" 2>nul
    rd /s /q C:\$Recycle.Bin 2>nul

    echo Deep clean finished.
)

else if "%option%"=="6" (
    echo Exiting...
    exit
)

else (
    echo Invalid option. Please choose a valid option.
)

set /p option=Choose option:

if "%option%"=="1,2,3,4,5" if "%option%"=="temp" (
    echo Cleaning......
)
set /p option=Choose option:

if "%option%"=="6" if "%option%"=="temp" (
    echo Exiting......
)