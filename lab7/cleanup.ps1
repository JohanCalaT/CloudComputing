# Script de limpieza para Lab 7
# Elimina todos los recursos creados

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Limpieza Lab 7 - Kubernetes Sidecars" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Preguntar confirmación
$confirm = Read-Host "¿Estás seguro de que quieres eliminar todos los recursos? (s/n)"
if ($confirm -ne "s" -and $confirm -ne "S") {
    Write-Host "Operación cancelada" -ForegroundColor Yellow
    exit 0
}

Write-Host ""

# Eliminar pod de Kubernetes
Write-Host "[1/3] Eliminando pod de Kubernetes..." -ForegroundColor Yellow
kubectl delete pod multi-container-pod --ignore-not-found=true 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Pod eliminado" -ForegroundColor Green
} else {
    Write-Host "⚠️  Pod no encontrado o ya eliminado" -ForegroundColor Yellow
}

# Eliminar ConfigMap
Write-Host "[2/3] Eliminando ConfigMap..." -ForegroundColor Yellow
kubectl delete configmap fluentd-config --ignore-not-found=true 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ ConfigMap eliminado" -ForegroundColor Green
} else {
    Write-Host "⚠️  ConfigMap no encontrado o ya eliminado" -ForegroundColor Yellow
}

# Detener servidor ELK
Write-Host "[3/3] Deteniendo servidor ELK..." -ForegroundColor Yellow
if (Test-Path "elk-server\docker-elk") {
    Set-Location "elk-server\docker-elk"
    
    # Preguntar si eliminar volúmenes
    $deleteVolumes = Read-Host "¿Eliminar también los volúmenes (datos de Elasticsearch)? (s/n)"
    
    if ($deleteVolumes -eq "s" -or $deleteVolumes -eq "S") {
        docker compose down -v 2>$null
        Write-Host "✅ Servidor ELK detenido y volúmenes eliminados" -ForegroundColor Green
    } else {
        docker compose down 2>$null
        Write-Host "✅ Servidor ELK detenido (volúmenes conservados)" -ForegroundColor Green
    }
    
    Set-Location ..\..
} else {
    Write-Host "⚠️  Servidor ELK no encontrado" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ✅ Limpieza Completada" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Recursos eliminados:" -ForegroundColor Cyan
Write-Host "  - Pod: multi-container-pod" -ForegroundColor White
Write-Host "  - ConfigMap: fluentd-config" -ForegroundColor White
Write-Host "  - Servidor ELK detenido" -ForegroundColor White
Write-Host ""

