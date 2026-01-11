# Script de gestion de procesos Python (Entorno Escritorio)
# Uso: . .\servicios.ps1  (para cargar las funciones)

# Funcion para listar procesos Python activos
function Get-PythonProcesses {
    Write-Host "Buscando procesos Python..." -ForegroundColor Yellow
    $processes = Get-Process python -ErrorAction SilentlyContinue
    if ($processes) {
        $processes | Select-Object Id, ProcessName, StartTime, CPU, @{Name = "Memory(MB)"; Expression = { [math]::Round($_.WS / 1MB, 2) } } | Format-Table -AutoSize
    }
    else {
        Write-Host "No hay procesos Python activos" -ForegroundColor Green
    }
}

# Funcion para verificar el estado del sistema (Solo Python)
function Get-SystemStatus {
    Write-Host ""
    Write-Host "===== ESTADO DEL SISTEMA (ESCRITORIO) =====" -ForegroundColor Cyan
    Write-Host ""
    
    # Verificar Procesos Python
    Write-Host "PROCESOS PYTHON:" -ForegroundColor Yellow
    $pythonProcesses = Get-Process python -ErrorAction SilentlyContinue
    if ($pythonProcesses) {
        Write-Host "  Estado: ACTIVO" -ForegroundColor Green
        Write-Host "  Procesos: $($pythonProcesses.Count)"
        $pythonProcesses | Select-Object Id, @{Name = "Uptime"; Expression = { (Get-Date) - $_.StartTime | ForEach-Object { "{0:hh\:mm\:ss}" -f $_ } } }, @{Name = "Memory(MB)"; Expression = { [math]::Round($_.WS / 1MB, 2) } } | Format-Table -AutoSize
    }
    else {
        Write-Host "  Estado: INACTIVO (Sin procesos Python en ejecución)" -ForegroundColor Gray
    }
    
    Write-Host "============================================" -ForegroundColor Cyan
    Write-Host ""
}

# Funcion para terminar todos los procesos Python
function Stop-AllPython {
    Write-Host "Terminando procesos Python..." -ForegroundColor Red
    $processes = Get-Process python -ErrorAction SilentlyContinue
    if ($processes) {
        Stop-Process -Name python -Force
        Write-Host "Procesos Python terminados" -ForegroundColor Green
    }
    else {
        Write-Host "No hay procesos Python para terminar" -ForegroundColor Green
    }
}

# Funcion para terminar un proceso Python especifico por PID
function Stop-PythonProcess {
    param(
        [Parameter(Mandatory = $true)]
        [int]$PID
    )
    Write-Host "Terminando proceso Python con PID $PID..." -ForegroundColor Red
    Stop-Process -Id $PID -Force -ErrorAction SilentlyContinue
    Write-Host "Proceso terminado" -ForegroundColor Green
}

# Mostrar ayuda
function Show-Help {
    Write-Host ""
    Write-Host "Comandos Disponibles (Entorno Escritorio):" -ForegroundColor White
    Write-Host "===========================================" -ForegroundColor White
    Write-Host ""
    Write-Host "Monitoreo:" -ForegroundColor Yellow
    Write-Host "   Get-SystemStatus       - Muestra estado general de procesos Python"
    Write-Host "   Get-PythonProcesses    - Lista procesos Python activos con detalles"
    Write-Host ""
    Write-Host "Gestion:" -ForegroundColor Red
    Write-Host "   Stop-AllPython         - Termina TODOS los procesos Python"
    Write-Host "   Stop-PythonProcess -PID <numero>  - Termina proceso especifico"
    Write-Host ""
    Write-Host "Ayuda:" -ForegroundColor Magenta
    Write-Host "   Show-Help              - Muestra esta ayuda"
    Write-Host ""
    Write-Host "===========================================" -ForegroundColor White
    Write-Host ""
    Write-Host "Tip: Ejecuta '. .\servicios.ps1' para cargar las funciones" -ForegroundColor Gray
    Write-Host ""
}

# Mostrar mensaje al cargar el script
Write-Host ""
Write-Host "Script de gestion cargado correctamente!" -ForegroundColor Green
Write-Host "Ejecuta 'Show-Help' para ver los comandos disponibles" -ForegroundColor Gray
Write-Host ""
