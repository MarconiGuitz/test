@echo off
echo Ejecutando limpieza...
call "C:\Program Files\Apache\Maven\bin\mvn.cmd" clean

echo Compilando...
call "C:\Program Files\Apache\Maven\bin\mvn.cmd" compile

echo Ejecutando pruebas...
call "C:\Program Files\Apache\Maven\bin\mvn.cmd" test

echo Generando reporte...
call "C:\Program Files\Apache\Maven\bin\mvn.cmd" surefire-report:report-only

if exist "target\site\surefire-report.html" (
    echo Abriendo reporte...
    start "" "target\site\surefire-report.html"
    echo ? REPORTE GENERADO EXITOSAMENTE
) else (
    echo ? No se pudo generar el reporte
)

pause
