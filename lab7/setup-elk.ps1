# Script para configurar el servidor ELK con Docker Compose
# Lab 7 - Kubernetes Sidecars

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Setup Servidor ELK - Lab 7" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar que Docker está instalado
Write-Host "[1/5] Verificando Docker..." -ForegroundColor Yellow
if (!(Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Error: Docker no está instalado" -ForegroundColor Red
    Write-Host "Instala Docker Desktop desde: https://www.docker.com/products/docker-desktop" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ Docker está instalado" -ForegroundColor Green

# Verificar que Docker está ejecutándose
Write-Host "[2/5] Verificando que Docker está ejecutándose..." -ForegroundColor Yellow
docker ps > $null 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error: Docker no está ejecutándose" -ForegroundColor Red
    Write-Host "Inicia Docker Desktop y vuelve a ejecutar este script" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ Docker está ejecutándose" -ForegroundColor Green

# Crear directorio elk-server si no existe
if (!(Test-Path "elk-server")) {
    New-Item -ItemType Directory -Path "elk-server" -Force | Out-Null
}

# Clonar el repositorio docker-elk si no existe
Write-Host "[3/5] Clonando repositorio docker-elk..." -ForegroundColor Yellow
if (!(Test-Path "elk-server\docker-elk")) {
    Set-Location "elk-server"
    git clone https://github.com/deviantony/docker-elk.git
    Set-Location ..
    Write-Host "✅ Repositorio clonado" -ForegroundColor Green
} else {
    Write-Host "✅ Repositorio ya existe" -ForegroundColor Green
}

# Ejecutar setup
Write-Host "[4/5] Ejecutando setup de ELK..." -ForegroundColor Yellow
Write-Host "Esto puede tardar varios minutos..." -ForegroundColor Yellow
Set-Location "elk-server\docker-elk"
docker compose up setup
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error en el setup de ELK" -ForegroundColor Red
    Set-Location ..\..
    exit 1
}
Write-Host "✅ Setup completado" -ForegroundColor Green

# Iniciar servicios
Write-Host "[5/5] Iniciando servicios ELK..." -ForegroundColor Yellow
Write-Host "Esto puede tardar varios minutos..." -ForegroundColor Yellow
docker compose up -d
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error al iniciar servicios" -ForegroundColor Red
    Set-Location ..\..
    exit 1
}
Set-Location ..\..

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ✅ Servidor ELK Iniciado" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Servicios disponibles:" -ForegroundColor Cyan
Write-Host "  - Elasticsearch: http://localhost:9200" -ForegroundColor White
Write-Host "  - Kibana: http://localhost:5601" -ForegroundColor White
Write-Host ""
Write-Host "Credenciales:" -ForegroundColor Cyan
Write-Host "  - Usuario: elastic" -ForegroundColor White
Write-Host "  - Password: changeme" -ForegroundColor White
Write-Host ""
Write-Host "Nota: Los servicios pueden tardar 1-2 minutos en estar completamente disponibles" -ForegroundColor Yellow
Write-Host ""
Write-Host "Para verificar el estado:" -ForegroundColor Cyan
Write-Host "  cd elk-server\docker-elk" -ForegroundColor White
Write-Host "  docker compose ps" -ForegroundColor White
Write-Host ""
Write-Host "Para ver los logs:" -ForegroundColor Cyan
Write-Host "  docker compose logs -f" -ForegroundColor White
Write-Host ""

