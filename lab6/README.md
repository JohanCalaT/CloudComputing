# Lab 06 - Despliegue Automatizado con Terraform en Google Cloud Storage

**Autor:** Johan Eduardo Cala Torra  
**Email:** jct576@inlumine.ual.es  
**Proyecto:** Cloud Computing Labs

---

## 📋 Descripción

Este laboratorio implementa el despliegue automatizado de infraestructura en **Google Cloud Storage** usando **Terraform**. 

### Objetivos:
- ✅ Crear un bucket en Google Cloud Storage
- ✅ Subir imágenes de portadas de libros al bucket
- ✅ Configurar acceso público a las imágenes
- ✅ Automatizar todo el proceso con Terraform

---

## 🏗️ Arquitectura

```
Google Cloud Storage
└── Bucket: cc-jct576-book-bucket
    ├── una_historia_de_espana (imagen pública)
    └── el_enigma_de_la_habitacion_622 (imagen pública)
```

---

## 📁 Estructura del Proyecto

```
lab6/
├── main.tf                          # Archivo principal de Terraform
├── variables.tf                     # Definición de variables
├── outputs.tf                       # Outputs del despliegue
├── terraform.tfvars.example         # Ejemplo de variables (copiar a terraform.tfvars)
├── gcp-identity.json.example        # Ejemplo de credenciales (copiar a gcp-identity.json)
├── .gitignore                       # Protege archivos sensibles
├── README.md                        # Este archivo
├── images/                          # Carpeta con las imágenes
│   ├── una_historia_de_espana.jpg
│   ├── el_enigma_de_la_habitacion_622.jpg
│   └── README_IMAGES.md
└── modules/
    └── Google-Storage/              # Módulo de Google Cloud Storage
        ├── provider.tf              # Configuración del provider
        ├── variables.tf             # Variables del módulo
        ├── main.tf                  # Recursos de infraestructura
        └── outputs.tf               # Outputs del módulo
```

---

## 🚀 Requisitos Previos

### 1. Software Necesario

- ✅ **Terraform** instalado (versión >= 1.0)
- ✅ **Google Cloud SDK (gcloud)** instalado y configurado
- ✅ Cuenta de **Google Cloud Platform** activa
- ✅ Proyecto creado en Google Cloud

### 2. Verificar Instalaciones

```powershell
# Verificar Terraform
terraform --version

# Verificar gcloud
gcloud --version

# Verificar autenticación
gcloud auth list

# Verificar proyecto activo
gcloud config get-value project
```

---

## 📝 Configuración Paso a Paso

### PASO 1: Crear Service Account en Google Cloud

1. Ve a la consola de Google Cloud: https://console.cloud.google.com/
2. Selecciona tu proyecto: `cloud-computing-labs-484114`
3. Ve a **IAM & Admin** > **Service Accounts**
4. Click en **+ CREATE SERVICE ACCOUNT**
5. Completa:
   - **Name:** `terraform-service-account`
   - **Description:** `Service account para Terraform`
6. Click **CREATE AND CONTINUE**
7. Asigna el rol: **Storage Admin** (para gestionar buckets)
8. Click **CONTINUE** y luego **DONE**

### PASO 2: Crear y Descargar la Clave JSON

1. En la lista de Service Accounts, encuentra la que acabas de crear
2. Click en los 3 puntos (⋮) > **Manage keys**
3. Click **ADD KEY** > **Create new key**
4. Selecciona **JSON**
5. Click **CREATE**
6. Se descargará un archivo JSON automáticamente
7. **Renombra** el archivo descargado a `gcp-identity.json`
8. **Mueve** el archivo a la carpeta `lab6/`

### PASO 3: Configurar las Credenciales

```powershell
# Navega a la carpeta del lab6
cd lab6

# Verifica que el archivo gcp-identity.json esté presente
ls gcp-identity.json
```

### PASO 4: Preparar las Imágenes

1. Descarga las imágenes de las portadas de los libros:
   - **Una historia de España** - Arturo Pérez-Reverte
   - **El enigma de la habitación 622** - Joël Dicker

2. Guárdalas en la carpeta `images/` con estos nombres exactos:
   - `una_historia_de_espana.jpg`
   - `el_enigma_de_la_habitacion_622.jpg`

**Tip:** Puedes buscar las portadas en Google Images o en sitios como:
- https://www.planetadelibros.com/
- https://www.casadellibro.com/
- Amazon

### PASO 5: Configurar Variables de Terraform

```powershell
# Copia el archivo de ejemplo
cp terraform.tfvars.example terraform.tfvars

# Edita el archivo terraform.tfvars con tus valores
notepad terraform.tfvars
```

**Contenido de `terraform.tfvars`:**

```hcl
# ID de tu proyecto de Google Cloud
gcp_project_id = "cloud-computing-labs-484114"

# Nombre del bucket (debe ser GLOBALMENTE ÚNICO)
# Usa tus iniciales o nombre para hacerlo único
bucket_name = "cc-jct576-book-bucket"
```

**⚠️ IMPORTANTE:** El nombre del bucket debe ser **globalmente único** en todo Google Cloud. Si obtienes un error de que ya existe, cambia el nombre agregando números o tu nombre.

---

## 🎯 Despliegue con Terraform

### PASO 6: Inicializar Terraform

```powershell
# Inicializa Terraform (descarga providers y módulos)
terraform init
```

**Salida esperada:**
```
Initializing modules...
Initializing the backend...
Initializing provider plugins...
Terraform has been successfully initialized!
```

### PASO 7: Validar la Configuración

```powershell
# Valida la sintaxis de los archivos
terraform validate
```

**Salida esperada:**
```
Success! The configuration is valid.
```

### PASO 8: Ver el Plan de Ejecución

```powershell
# Muestra qué recursos se crearán
terraform plan
```

**Esto mostrará:**
- 1 bucket de Google Cloud Storage
- 2 objetos (imágenes)
- 2 controles de acceso público

### PASO 9: Aplicar el Despliegue

```powershell
# Despliega la infraestructura
terraform apply
```

**Terraform te pedirá confirmación:**
```
Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value:
```

**Escribe:** `yes` y presiona Enter

### PASO 10: Verificar el Despliegue

Después de que termine, verás un resumen con las URLs de las imágenes:

```
Outputs:

bucket_name = "cc-jct576-book-bucket"
image_enigma_habitacion_url = "https://storage.googleapis.com/cc-jct576-book-bucket/el_enigma_de_la_habitacion_622"
image_una_historia_espana_url = "https://storage.googleapis.com/cc-jct576-book-bucket/una_historia_de_espana"
summary = <<EOT

========================================
DESPLIEGUE COMPLETADO EXITOSAMENTE
========================================

Bucket creado: cc-jct576-book-bucket

URLs de las imágenes:
- Una historia de España: https://storage.googleapis.com/cc-jct576-book-bucket/una_historia_de_espana
- El enigma de la habitación 622: https://storage.googleapis.com/cc-jct576-book-bucket/el_enigma_de_la_habitacion_622

Puedes acceder a las imágenes directamente desde tu navegador usando las URLs anteriores.

========================================
EOT
```

---

## ✅ Verificación

### Opción 1: Desde el Navegador

Copia las URLs de las imágenes y ábrelas en tu navegador. Deberías ver las imágenes de las portadas.

### Opción 2: Desde Google Cloud Console

1. Ve a: https://console.cloud.google.com/storage/browser
2. Busca tu bucket: `cc-jct576-book-bucket`
3. Verifica que las 2 imágenes estén ahí
4. Click en cada imagen y verifica que sean públicas

### Opción 3: Desde gcloud CLI

```powershell
# Listar buckets
gcloud storage buckets list

# Listar objetos en el bucket
gcloud storage ls gs://cc-jct576-book-bucket/

# Ver detalles de un objeto
gcloud storage objects describe gs://cc-jct576-book-bucket/una_historia_de_espana
```

---

## 🔄 Comandos Útiles de Terraform

```powershell
# Ver el estado actual
terraform show

# Ver solo los outputs
terraform output

# Ver un output específico
terraform output bucket_name

# Formatear archivos .tf
terraform fmt

# Refrescar el estado
terraform refresh

# Ver el plan sin aplicar
terraform plan

# Aplicar cambios
terraform apply

# Aplicar sin pedir confirmación (¡cuidado!)
terraform apply -auto-approve

# Destruir toda la infraestructura
terraform destroy
```

---

## 🧹 Limpieza (Destruir Recursos)

**⚠️ ADVERTENCIA:** Esto eliminará el bucket y todas las imágenes.

```powershell
# Destruir todos los recursos creados
terraform destroy
```

Terraform te pedirá confirmación. Escribe `yes` para confirmar.

---

## 🐛 Solución de Problemas

### Error: "Bucket name already exists"

**Problema:** El nombre del bucket ya está en uso globalmente.

**Solución:** Cambia el `bucket_name` en `terraform.tfvars` a algo único:
```hcl
bucket_name = "cc-jct576-book-bucket-2026"
```

### Error: "Permission denied"

**Problema:** El Service Account no tiene permisos suficientes.

**Solución:**
1. Ve a IAM & Admin en Google Cloud Console
2. Encuentra tu Service Account
3. Asegúrate de que tenga el rol **Storage Admin**

### Error: "File not found: gcp-identity.json"

**Problema:** El archivo de credenciales no está en la ubicación correcta.

**Solución:**
```powershell
# Verifica que el archivo exista
ls gcp-identity.json

# Si no existe, cópialo desde donde lo descargaste
cp ~/Downloads/tu-archivo-descargado.json ./gcp-identity.json
```

### Error: "Image file not found"

**Problema:** Las imágenes no están en la carpeta `images/`.

**Solución:**
```powershell
# Verifica que las imágenes existan
ls images/

# Deben estar:
# - una_historia_de_espana.jpg
# - el_enigma_de_la_habitacion_622.jpg
```

---

## 📚 Recursos Adicionales

- [Documentación de Terraform](https://www.terraform.io/docs)
- [Google Cloud Storage con Terraform](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket)
- [Tutorial de Terraform](https://learn.hashicorp.com/terraform)
- [Google Cloud Console](https://console.cloud.google.com/)

---

## 📝 Notas Importantes

1. **Seguridad:**
   - ⚠️ NUNCA subas `gcp-identity.json` a Git
   - ⚠️ NUNCA subas `terraform.tfvars` a Git
   - El `.gitignore` ya está configurado para proteger estos archivos

2. **Costos:**
   - Google Cloud Storage tiene costos asociados
   - Para este lab, el costo es mínimo (céntimos)
   - Recuerda destruir los recursos cuando termines: `terraform destroy`

3. **Nombres únicos:**
   - Los nombres de buckets deben ser globalmente únicos
   - Usa tus iniciales o nombre para evitar conflictos

4. **Imágenes públicas:**
   - Las imágenes se configuran como públicas automáticamente
   - Cualquiera con la URL puede acceder a ellas

---

## ✨ Tips y Mejores Prácticas

1. **Antes de aplicar:** Siempre ejecuta `terraform plan` para ver qué se va a crear

2. **Versionado:** Usa Git para versionar tu código (excepto archivos sensibles)

3. **Módulos:** La estructura modular facilita la reutilización del código

4. **Variables:** Usa variables para hacer el código más flexible

5. **Outputs:** Los outputs te permiten obtener información importante después del despliegue

6. **Estado:** Terraform guarda el estado en `terraform.tfstate`. No lo borres ni edites manualmente.

---

## 🎓 Entregables del Lab

Para completar el laboratorio, debes entregar:

1. ✅ Código Terraform funcionando
2. ✅ Screenshots del bucket creado en Google Cloud Console
3. ✅ URLs públicas de las imágenes funcionando
4. ✅ Output de `terraform apply` exitoso
5. ✅ Memoria/Informe del laboratorio

---

## 👤 Autor

**Johan Eduardo Cala Torra**
Email: jct576@inlumine.ual.es
Proyecto: cloud-computing-labs-484114

---

## 📅 Fecha

Febrero 2026

---

**¡Éxito con tu laboratorio! 🚀**

