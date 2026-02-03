# 🚀 Quick Start - Guía Rápida

Esta es una guía ultra-rápida para desplegar el laboratorio en 5 minutos.

---

## ⚡ Pasos Rápidos

### 1. Preparar Credenciales (5 min)

```powershell
# 1. Ve a Google Cloud Console
# 2. Crea un Service Account con rol "Storage Admin"
# 3. Descarga la clave JSON
# 4. Renómbrala a gcp-identity.json y muévela a esta carpeta
```

### 2. Preparar Imágenes (2 min)

```powershell
# Descarga las portadas de los libros y guárdalas en images/ con estos nombres:
# - una_historia_de_espana.jpg
# - el_enigma_de_la_habitacion_622.jpg
```

### 3. Configurar Variables (1 min)

```powershell
# Copia el archivo de ejemplo
cp terraform.tfvars.example terraform.tfvars

# Edita terraform.tfvars y cambia:
# - gcp_project_id: tu ID de proyecto
# - bucket_name: un nombre único (ej: cc-tunombre-book-bucket)
notepad terraform.tfvars
```

### 4. Desplegar (2 min)

```powershell
# Inicializar Terraform
terraform init

# Ver el plan
terraform plan

# Aplicar (crear recursos)
terraform apply
# Escribe "yes" cuando te lo pida
```

### 5. Verificar

```powershell
# Ver las URLs de las imágenes
terraform output

# Copia las URLs y ábrelas en tu navegador
```

---

## 🧹 Limpiar (Destruir Recursos)

```powershell
terraform destroy
# Escribe "yes" cuando te lo pida
```

---

## 📋 Checklist

Antes de ejecutar `terraform apply`, verifica:

- [ ] Archivo `gcp-identity.json` en la carpeta lab6
- [ ] Archivo `terraform.tfvars` configurado con tus valores
- [ ] Imágenes en la carpeta `images/`
- [ ] Google Cloud SDK instalado y autenticado
- [ ] Terraform instalado

---

## 🆘 Ayuda Rápida

**Error de bucket existente:**
```powershell
# Cambia el nombre del bucket en terraform.tfvars
bucket_name = "cc-tunombre-book-bucket-2026"
```

**Error de permisos:**
```powershell
# Verifica que el Service Account tenga el rol "Storage Admin"
```

**Ver outputs después del despliegue:**
```powershell
terraform output
```

---

Para más detalles, consulta el **README.md** completo.

