# Script de configuración para Lab 06 - Google Cloud Storage con Terraform
# Autor: Johan Eduardo Cala Torra

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Lab 06 - Setup Script" -ForegroundColor Cyan
Write-Host "  Google Cloud Storage con Terraform" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Función para verificar si un comando existe
function Test-Command {
    param($Command)
    try {
        if (Get-Command $Command -ErrorAction Stop) {
            return $true
        }
    }
    catch {
        return $false
    }
}

# 1. Verificar requisitos
Write-Host "[1/5] Verificando requisitos..." -ForegroundColor Yellow

# Verificar Terraform
if (Test-Command "terraform") {
    $terraformVersion = terraform --version | Select-Object -First 1
    Write-Host "  ✓ Terraform instalado: $terraformVersion" -ForegroundColor Green
} else {
    Write-Host "  ✗ Terraform NO está instalado" -ForegroundColor Red
    Write-Host "    Instálalo desde: https://www.terraform.io/downloads" -ForegroundColor Yellow
    exit 1
}

# Verificar gcloud
if (Test-Command "gcloud") {
    $gcloudVersion = gcloud --version | Select-Object -First 1
    Write-Host "  ✓ Google Cloud SDK instalado: $gcloudVersion" -ForegroundColor Green
} else {
    Write-Host "  ✗ Google Cloud SDK NO está instalado" -ForegroundColor Red
    Write-Host "    Instálalo desde: https://cloud.google.com/sdk/docs/install" -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# 2. Verificar archivos necesarios
Write-Host "[2/5] Verificando archivos necesarios..." -ForegroundColor Yellow

# Verificar gcp-identity.json
if (Test-Path "gcp-identity.json") {
    Write-Host "  ✓ Archivo gcp-identity.json encontrado" -ForegroundColor Green
} else {
    Write-Host "  ✗ Archivo gcp-identity.json NO encontrado" -ForegroundColor Red
    Write-Host "    1. Crea un Service Account en Google Cloud Console" -ForegroundColor Yellow
    Write-Host "    2. Descarga la clave JSON" -ForegroundColor Yellow
    Write-Host "    3. Renómbrala a gcp-identity.json y muévela a esta carpeta" -ForegroundColor Yellow
    exit 1
}

# Verificar terraform.tfvars
if (Test-Path "terraform.tfvars") {
    Write-Host "  ✓ Archivo terraform.tfvars encontrado" -ForegroundColor Green
} else {
    Write-Host "  ⚠ Archivo terraform.tfvars NO encontrado" -ForegroundColor Yellow
    Write-Host "    Creando desde terraform.tfvars.example..." -ForegroundColor Yellow
    Copy-Item "terraform.tfvars.example" "terraform.tfvars"
    Write-Host "  ✓ Archivo terraform.tfvars creado" -ForegroundColor Green
    Write-Host "    ⚠ IMPORTANTE: Edita terraform.tfvars con tus valores antes de continuar" -ForegroundColor Yellow
    Write-Host "    Presiona cualquier tecla para abrir el archivo..." -ForegroundColor Yellow
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    notepad "terraform.tfvars"
    Write-Host "    Después de editar, presiona cualquier tecla para continuar..." -ForegroundColor Yellow
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# Verificar imágenes
Write-Host "  Verificando imágenes..." -ForegroundColor Yellow
$image1 = Test-Path "images/una_historia_de_espana.jpg"
$image2 = Test-Path "images/el_enigma_de_la_habitacion_622.jpg"

if ($image1 -and $image2) {
    Write-Host "  ✓ Ambas imágenes encontradas" -ForegroundColor Green
} else {
    Write-Host "  ⚠ Faltan imágenes:" -ForegroundColor Yellow
    if (-not $image1) {
        Write-Host "    - una_historia_de_espana.jpg" -ForegroundColor Yellow
    }
    if (-not $image2) {
        Write-Host "    - el_enigma_de_la_habitacion_622.jpg" -ForegroundColor Yellow
    }
    Write-Host "    Consulta images/README_IMAGES.md para más información" -ForegroundColor Yellow
}

Write-Host ""

# 3. Inicializar Terraform
Write-Host "[3/5] Inicializando Terraform..." -ForegroundColor Yellow
terraform init
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✓ Terraform inicializado correctamente" -ForegroundColor Green
} else {
    Write-Host "  ✗ Error al inicializar Terraform" -ForegroundColor Red
    exit 1
}

Write-Host ""

# 4. Validar configuración
Write-Host "[4/5] Validando configuración..." -ForegroundColor Yellow
terraform validate
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✓ Configuración válida" -ForegroundColor Green
} else {
    Write-Host "  ✗ Configuración inválida" -ForegroundColor Red
    exit 1
}

Write-Host ""

# 5. Mostrar plan
Write-Host "[5/5] Mostrando plan de ejecución..." -ForegroundColor Yellow
Write-Host ""
terraform plan

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Setup completado" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Siguiente paso:" -ForegroundColor Green
Write-Host "  terraform apply" -ForegroundColor White
Write-Host ""
Write-Host "Para destruir los recursos después:" -ForegroundColor Yellow
Write-Host "  terraform destroy" -ForegroundColor White
Write-Host ""

