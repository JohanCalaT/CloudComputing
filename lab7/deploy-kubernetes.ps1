# Script para desplegar el pod de Kubernetes con sidecar
# Lab 7 - Kubernetes Sidecars

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Deploy Kubernetes Pod - Lab 7" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar que kubectl está instalado
Write-Host "[1/4] Verificando kubectl..." -ForegroundColor Yellow
if (!(Get-Command kubectl -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Error: kubectl no está instalado" -ForegroundColor Red
    Write-Host "Instala kubectl desde: https://kubernetes.io/docs/tasks/tools/" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ kubectl está instalado" -ForegroundColor Green

# Verificar que hay un cluster de Kubernetes disponible
Write-Host "[2/4] Verificando cluster de Kubernetes..." -ForegroundColor Yellow
kubectl cluster-info > $null 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error: No hay un cluster de Kubernetes disponible" -ForegroundColor Red
    Write-Host "Inicia Docker Desktop y habilita Kubernetes, o usa Minikube" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ Cluster de Kubernetes disponible" -ForegroundColor Green

# Crear ConfigMap con la configuración de Fluentd
Write-Host "[3/4] Creando ConfigMap para Fluentd..." -ForegroundColor Yellow
kubectl delete configmap fluentd-config --ignore-not-found=true > $null 2>&1
kubectl create configmap fluentd-config --from-file=fluentd.conf=kubernetes\fluentd.conf
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error al crear ConfigMap" -ForegroundColor Red
    exit 1
}
Write-Host "✅ ConfigMap creado" -ForegroundColor Green

# Desplegar el pod
Write-Host "[4/4] Desplegando pod multi-contenedor..." -ForegroundColor Yellow
kubectl apply -f kubernetes\multi-container-pod.yaml
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error al desplegar pod" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Pod desplegado" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ✅ Despliegue Completado" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Para ver el estado del pod:" -ForegroundColor Cyan
Write-Host "  kubectl get pods multi-container-pod" -ForegroundColor White
Write-Host ""
Write-Host "Para ver los logs del generador de citas:" -ForegroundColor Cyan
Write-Host "  kubectl logs multi-container-pod -c cite-generator" -ForegroundColor White
Write-Host ""
Write-Host "Para ver los logs del sidecar Fluentd:" -ForegroundColor Cyan
Write-Host "  kubectl logs multi-container-pod -c fluentd" -ForegroundColor White
Write-Host ""
Write-Host "Para ver los logs generados en el archivo:" -ForegroundColor Cyan
Write-Host "  kubectl exec -t multi-container-pod --container cite-generator -- cat /var/log/app.log" -ForegroundColor White
Write-Host ""
Write-Host "Para acceder a Kibana:" -ForegroundColor Cyan
Write-Host "  http://localhost:5601" -ForegroundColor White
Write-Host "  Usuario: elastic" -ForegroundColor White
Write-Host "  Password: changeme" -ForegroundColor White
Write-Host ""

