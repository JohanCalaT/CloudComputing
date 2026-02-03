# 🎯 EMPEZAR AQUÍ - Lab 6

**¡Bienvenido al Lab 6 de Cloud Computing!**

Este archivo te guiará para empezar rápidamente.

---

## 📚 ¿Qué hay en este laboratorio?

Este lab te enseña a desplegar infraestructura en **Google Cloud Storage** usando **Terraform**.

**Crearás:**
- ✅ Un bucket en Google Cloud Storage
- ✅ Subirás 2 imágenes de portadas de libros
- ✅ Las imágenes serán públicas (accesibles por URL)

**Todo automatizado con Terraform!** 🚀

---

## 🗺️ Guías Disponibles

Tenemos **3 niveles de documentación** según tu experiencia:

### 1️⃣ **QUICK_START.md** - Para los que tienen prisa
⏱️ **5 minutos**  
📄 Guía ultra-rápida con comandos esenciales  
👉 **[Abrir QUICK_START.md](QUICK_START.md)**

### 2️⃣ **README.md** - Guía completa paso a paso
⏱️ **30 minutos**  
📄 Explicación detallada de todo el proceso  
👉 **[Abrir README.md](README.md)**

### 3️⃣ **COMANDOS_REFERENCIA.md** - Referencia de comandos
⏱️ **Consulta cuando lo necesites**  
📄 Todos los comandos útiles de Terraform y gcloud  
👉 **[Abrir COMANDOS_REFERENCIA.md](COMANDOS_REFERENCIA.md)**

---

## 🚀 Inicio Rápido (3 pasos)

### Paso 1: Preparar Credenciales

1. Ve a [Google Cloud Console](https://console.cloud.google.com/)
2. Crea un **Service Account** con rol **Storage Admin**
3. Descarga la clave JSON
4. Renómbrala a `gcp-identity.json` y ponla en esta carpeta

### Paso 2: Configurar Variables

```powershell
# Copia el archivo de ejemplo
cp terraform.tfvars.example terraform.tfvars

# Edita con tus valores
notepad terraform.tfvars
```

Cambia:
- `gcp_project_id` → Tu ID de proyecto de Google Cloud
- `bucket_name` → Un nombre único (ej: `cc-tunombre-book-bucket`)

### Paso 3: Desplegar

```powershell
# Opción A: Usar el script automático
.\setup.ps1

# Opción B: Manual
terraform init
terraform plan
terraform apply
```

**¡Listo!** 🎉

---

## 📋 Checklist Antes de Empezar

Verifica que tienes todo:

- [ ] **Terraform** instalado (`terraform --version`)
- [ ] **Google Cloud SDK** instalado (`gcloud --version`)
- [ ] **Cuenta de Google Cloud** activa
- [ ] **Proyecto creado** en Google Cloud
- [ ] **Credenciales** descargadas (gcp-identity.json)
- [ ] **Imágenes** de las portadas de libros (en carpeta `images/`)

---

## 🆘 ¿Necesitas Ayuda?

### Si tienes un error:
1. Consulta la sección **"Solución de Problemas"** en [README.md](README.md)
2. Revisa [COMANDOS_REFERENCIA.md](COMANDOS_REFERENCIA.md)

### Errores comunes:

**"Bucket name already exists"**
→ Cambia el `bucket_name` en `terraform.tfvars` a algo único

**"Permission denied"**
→ Verifica que el Service Account tenga rol "Storage Admin"

**"File not found: gcp-identity.json"**
→ Asegúrate de que el archivo esté en la carpeta `lab6/`

---

## 📁 Estructura de Archivos

```
lab6/
├── 📖 EMPEZAR_AQUI.md          ← Estás aquí
├── 📖 README.md                 ← Guía completa
├── 📖 QUICK_START.md            ← Guía rápida
├── 📖 COMANDOS_REFERENCIA.md    ← Comandos útiles
├── 📖 RESUMEN_PROYECTO.md       ← Resumen técnico
│
├── 🔧 main.tf                   ← Archivo principal de Terraform
├── 🔧 variables.tf              ← Variables
├── 🔧 outputs.tf                ← Outputs
├── 📝 terraform.tfvars.example  ← Plantilla de variables
├── 🔑 gcp-identity.json.example ← Plantilla de credenciales
├── 🤖 setup.ps1                 ← Script de automatización
│
├── 📁 modules/
│   └── Google-Storage/          ← Módulo de Terraform
│       ├── provider.tf
│       ├── variables.tf
│       ├── main.tf
│       └── outputs.tf
│
└── 📁 images/                   ← Imágenes de portadas
    ├── una_historia_de_espana.jpg
    ├── el_enigma_de_la_habitacion_622.jpg
    └── README_IMAGES.md
```

---

## 🎓 ¿Qué Aprenderás?

- ✅ Infraestructura como Código (IaC)
- ✅ Terraform básico e intermedio
- ✅ Google Cloud Storage
- ✅ Módulos de Terraform
- ✅ Service Accounts de GCP
- ✅ Gestión de permisos (IAM)
- ✅ Automatización con scripts

---

## 🎯 Siguiente Paso

**Elige tu camino:**

### 🏃 Tengo prisa (5 min)
→ Abre **[QUICK_START.md](QUICK_START.md)**

### 🚶 Quiero entender todo (30 min)
→ Abre **[README.md](README.md)**

### 🤖 Quiero automatizar
→ Ejecuta `.\setup.ps1`

---

## 💡 Tip

Si es tu primera vez con Terraform, te recomendamos seguir la **guía completa** ([README.md](README.md)) para entender bien cada paso.

---

**¡Éxito con tu laboratorio! 🚀**

---

**Autor:** Johan Eduardo Cala Torra  
**Email:** jct576@inlumine.ual.es  
**Proyecto:** cloud-computing-labs-484114

