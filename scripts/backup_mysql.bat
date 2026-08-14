@echo off
cd /d "%~dp0.."

set "BACKUP_DIR=backups"
set "BACKUP_FILE=backups\shopping_mall_db_backup.sql"
set "MYSQLDUMP_PATH=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqldump.exe"

if not exist "%BACKUP_DIR%" (
    mkdir "%BACKUP_DIR%"
)

echo MySQL backup start...
echo.

"%MYSQLDUMP_PATH%" -u root -p --result-file="%BACKUP_FILE%" shopping_mall_db

if errorlevel 1 (
    echo.
    echo Backup failed.
    pause
    exit /b 1
)

echo.
echo MySQL backup completed.
echo Backup file: %BACKUP_FILE%
pause