@echo off
cd /d "%~dp0.."

set "BACKUP_FILE=backups\shopping_mall_db_backup.sql"
set "MYSQL_PATH=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
set "RESTORE_DB=shopping_mall_db_restore_test"

echo MySQL restore test start...
echo.

"%MYSQL_PATH%" -u root -p -e "DROP DATABASE IF EXISTS %RESTORE_DB%; CREATE DATABASE %RESTORE_DB% DEFAULT CHARACTER SET utf8mb4 DEFAULT COLLATE utf8mb4_unicode_ci;"

if errorlevel 1 (
    echo.
    echo Restore test database creation failed.
    pause
    exit /b 1
)

"%MYSQL_PATH%" -u root -p %RESTORE_DB% < "%BACKUP_FILE%"

if errorlevel 1 (
    echo.
    echo Restore failed.
    pause
    exit /b 1
)

echo.
echo MySQL restore completed.
echo Restore database: %RESTORE_DB%
pause