@echo off
chcp 65001 > nul
title BACKEND ASP.NET CORE MVC - QUẢN LÝ CỬA HÀNG NƯỚC HOA LUXURY

echo ====================================================================
echo    HE THONG WEBSITE QUAN LY NUOC HOA (ASP.NET CORE MVC .NET 9)
echo    Ket noi: Microsoft SQL Server (SQLEXPRESS) - Windows Auth
echo    Port: http://localhost:3000
echo ====================================================================
echo.

where dotnet >nul 2>&1
if %errorlevel% neq 0 (
    echo [LOI] Khong tim thay .NET SDK tren may tinh cua ban!
    echo Vui long cai dat .NET SDK 9.0 tai: https://dotnet.microsoft.com/download
    pause
    exit /b 1
)

echo [1/3] Dang kiem tra va bien dich du an ASP.NET Core...
dotnet build QuanLyNuocHoa\QuanLyNuocHoa.csproj
if %errorlevel% neq 0 (
    echo [LOI] Bien dich that bai! Vui long kiem tra lai ma nguon.
    pause
    exit /b 1
)

echo.
echo [2/3] Tu dong mo trinh duyet sau 3 giay...
start "" cmd /c "timeout /t 3 /nobreak >nul & start http://localhost:3000"

echo.
echo [3/3] Dang khoi dong Web Server ASP.NET Core tai http://localhost:3000 ...
echo Nhan Ctrl + C de dung server.
echo.
dotnet run --project QuanLyNuocHoa\QuanLyNuocHoa.csproj

pause
