param(
    [string]$Action
)

# Cargar funciones auxiliares si existen, sino definir locales simplificadas
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$serviciosPath = Join-Path $scriptPath "servicios.ps1"

if (Test-Path $serviciosPath) {
    . $serviciosPath
}
else {
    Write-Warning "No se encontro servicios.ps1. Funcionalidad limitada."
    function Get-SystemStatus { Get-Process python -ErrorAction SilentlyContinue }
    function Stop-AllPython { Stop-Process -Name python -Force -ErrorAction SilentlyContinue }
}

function Show-Menu {
    Clear-Host
    Write-Host "=== GESTOR DE PROCESOS PYTHON (ESCRITORIO) ===" -ForegroundColor Cyan
    Write-Host "1. Ver Estado del Sistema (Procesos Python)"
    Write-Host "2. Detener TODOS los procesos Python"
    Write-Host "3. Detener proceso especifico (PID)"
    Write-Host "4. Salir"
    Write-Host "==============================================" -ForegroundColor Cyan
}

# Main Entry Point
if ($Action) {
    switch ($Action.ToLower()) {
        "check" { Get-SystemStatus }
        "stop" { Stop-AllPython }
        "status" { Get-SystemStatus }
        default { Write-Host "Accion invalida. Use: check, status, stop." -ForegroundColor Red }
    }
}
else {
    # Interactive Menu
    while ($true) {
        Show-Menu
        $choice = Read-Host "Seleccione una opcion (1-4)"
        
        switch ($choice) {
            "1" { 
                Get-SystemStatus
                Pause
            }
            "2" { 
                Stop-AllPython
                Pause
            }
            "3" {
                $pidToKill = Read-Host "Ingrese el PID del proceso a terminar"
                if ($pidToKill -match "^\d+$") {
                    Stop-PythonProcess -PID $pidToKill
                }
                else {
                    Write-Host "PID invalido." -ForegroundColor Red
                }
                Pause
            }
            "4" { exit }
            default { Write-Host "Opcion invalida." -ForegroundColor Red; Start-Sleep -Seconds 1 }
        }
    }
}
