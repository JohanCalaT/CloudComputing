# 📖 Comandos de Referencia - Lab 06

Guía rápida de comandos útiles para el laboratorio.

---

## 🔧 Comandos de Terraform

### Inicialización y Configuración

```powershell
# Inicializar Terraform (primera vez)
terraform init

# Reinicializar (si cambias providers o módulos)
terraform init -upgrade

# Validar sintaxis de archivos
terraform validate

# Formatear archivos .tf automáticamente
terraform fmt

# Formatear recursivamente
terraform fmt -recursive
```

### Planificación y Despliegue

```powershell
# Ver plan de ejecución (qué se va a crear/modificar/destruir)
terraform plan

# Guardar el plan en un archivo
terraform plan -out=tfplan

# Aplicar cambios (crear/modificar infraestructura)
terraform apply

# Aplicar sin pedir confirmación (¡cuidado!)
terraform apply -auto-approve

# Aplicar un plan guardado
terraform apply tfplan

# Aplicar solo un recurso específico
terraform apply -target=module.google_storage.google_storage_bucket.book_images_bucket
```

### Consulta de Estado

```powershell
# Ver el estado actual completo
terraform show

# Ver solo los outputs
terraform output

# Ver un output específico
terraform output bucket_name
terraform output image_urls

# Ver outputs en formato JSON
terraform output -json

# Listar todos los recursos en el estado
terraform state list

# Ver detalles de un recurso específico
terraform state show module.google_storage.google_storage_bucket.book_images_bucket
```

### Actualización y Sincronización

```powershell
# Refrescar el estado (sincronizar con la realidad)
terraform refresh

# Importar un recurso existente al estado
terraform import google_storage_bucket.book_images_bucket nombre-del-bucket
```

### Destrucción

```powershell
# Destruir toda la infraestructura
terraform destroy

# Destruir sin pedir confirmación (¡cuidado!)
terraform destroy -auto-approve

# Destruir solo un recurso específico
terraform destroy -target=module.google_storage.google_storage_bucket_object.image_una_historia_espana
```

### Debugging

```powershell
# Habilitar logs detallados
$env:TF_LOG="DEBUG"
terraform apply

# Guardar logs en archivo
$env:TF_LOG="DEBUG"
$env:TF_LOG_PATH="terraform.log"
terraform apply

# Deshabilitar logs
Remove-Item Env:\TF_LOG
Remove-Item Env:\TF_LOG_PATH
```

---

## ☁️ Comandos de Google Cloud (gcloud)

### Autenticación y Configuración

```powershell
# Ver versión de gcloud
gcloud --version

# Listar cuentas autenticadas
gcloud auth list

# Autenticarse con una cuenta
gcloud auth login

# Ver proyecto activo
gcloud config get-value project

# Cambiar proyecto activo
gcloud config set project cloud-computing-labs-484114

# Ver configuración completa
gcloud config list

# Listar todos los proyectos
gcloud projects list
```

### Google Cloud Storage

```powershell
# Listar todos los buckets
gcloud storage buckets list

# Listar buckets con más detalles
gcloud storage buckets list --format="table(name,location,storageClass)"

# Ver detalles de un bucket específico
gcloud storage buckets describe gs://cc-jct576-book-bucket

# Listar objetos en un bucket
gcloud storage ls gs://cc-jct576-book-bucket/

# Listar con detalles
gcloud storage ls -l gs://cc-jct576-book-bucket/

# Ver detalles de un objeto
gcloud storage objects describe gs://cc-jct576-book-bucket/una_historia_de_espana

# Descargar un objeto
gcloud storage cp gs://cc-jct576-book-bucket/una_historia_de_espana ./descargado.jpg

# Subir un objeto manualmente
gcloud storage cp ./mi-imagen.jpg gs://cc-jct576-book-bucket/

# Hacer un objeto público
gcloud storage objects update gs://cc-jct576-book-bucket/una_historia_de_espana --add-acl-grant=entity=allUsers,role=READER

# Eliminar un objeto
gcloud storage rm gs://cc-jct576-book-bucket/una_historia_de_espana

# Eliminar un bucket (debe estar vacío)
gcloud storage buckets delete gs://cc-jct576-book-bucket
```

### Service Accounts

```powershell
# Listar service accounts
gcloud iam service-accounts list

# Crear un service account
gcloud iam service-accounts create terraform-sa --display-name="Terraform Service Account"

# Asignar rol a service account
gcloud projects add-iam-policy-binding cloud-computing-labs-484114 --member="serviceAccount:terraform-sa@cloud-computing-labs-484114.iam.gserviceaccount.com" --role="roles/storage.admin"

# Crear clave JSON para service account
gcloud iam service-accounts keys create gcp-identity.json --iam-account=terraform-sa@cloud-computing-labs-484114.iam.gserviceaccount.com

# Listar claves de un service account
gcloud iam service-accounts keys list --iam-account=terraform-sa@cloud-computing-labs-484114.iam.gserviceaccount.com
```

---

## 🔍 Comandos de Verificación

### Verificar Instalaciones

```powershell
# Verificar Terraform
terraform --version

# Verificar gcloud
gcloud --version

# Verificar autenticación de gcloud
gcloud auth list

# Verificar proyecto activo
gcloud config get-value project
```

### Verificar Archivos Locales

```powershell
# Listar archivos en el directorio actual
ls

# Verificar que exista gcp-identity.json
Test-Path gcp-identity.json

# Verificar que exista terraform.tfvars
Test-Path terraform.tfvars

# Listar imágenes
ls images/

# Ver contenido de terraform.tfvars
cat terraform.tfvars

# Ver estructura del proyecto
tree /F
```

---

## 🌐 URLs Útiles

### Consolas Web

```
# Google Cloud Console
https://console.cloud.google.com/

# Storage Browser
https://console.cloud.google.com/storage/browser

# IAM & Admin
https://console.cloud.google.com/iam-admin

# Service Accounts
https://console.cloud.google.com/iam-admin/serviceaccounts
```

### Acceso a Imágenes

```
# Formato de URL pública de Google Cloud Storage
https://storage.googleapis.com/NOMBRE-DEL-BUCKET/NOMBRE-DEL-OBJETO

# Ejemplo:
https://storage.googleapis.com/cc-jct576-book-bucket/una_historia_de_espana
```

---

## 🆘 Comandos de Troubleshooting

```powershell
# Ver logs de Terraform
cat terraform.log

# Ver estado de Terraform en formato JSON
terraform show -json | ConvertFrom-Json

# Verificar conectividad con Google Cloud
gcloud auth application-default print-access-token

# Probar credenciales
gcloud auth application-default login

# Limpiar caché de Terraform
Remove-Item -Recurse -Force .terraform/
terraform init

# Ver variables de entorno
Get-ChildItem Env: | Where-Object {$_.Name -like "*GOOGLE*" -or $_.Name -like "*TF*"}
```

---

## 📝 Notas

- Reemplaza `cc-jct576-book-bucket` con el nombre de tu bucket
- Reemplaza `cloud-computing-labs-484114` con tu ID de proyecto
- Los comandos con `¡cuidado!` pueden ser destructivos
- Siempre ejecuta `terraform plan` antes de `terraform apply`

---

**Tip:** Guarda este archivo como referencia rápida durante el laboratorio.

