@echo off
echo Đang dọn dẹp tiến trình cũ...
taskkill /f /im UniGate.Server.exe /im UniGate.LoadBalancer.exe 2>nul

echo Đang khởi động Server 7100...
dotnet run --project UniGate.Server --launch-profile Server_7100

echo Đang khởi động Server 7200...
dotnet run --project UniGate.Server --launch-profile Server_7200

echo Đang khởi động Load Balancer 7030...
dotnet run --project UniGate.LoadBalancer --launch-profile LoadBalancer_7030

echo Đang khởi động App Student...
dotnet run --project UniGate.Student

echo Hệ thống đã sẵn sàng!