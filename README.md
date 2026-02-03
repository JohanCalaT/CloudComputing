# Cloud Computing - Laboratorios

**Autor:** Johan Eduardo Cala Torra  
**Email:** jct576@inlumine.ual.es  
**Universidad:** Universidad de Almería  
**Asignatura:** Cloud Computing

---

## 📚 Descripción

Este repositorio contiene los laboratorios prácticos de la asignatura de Cloud Computing del Máster en Tecnologías y Aplicaciones en Ingeniería Informática.

---

## 📁 Estructura del Repositorio

```
CloudComputing/
├── lab1/                    # Laboratorio 1
├── lab3/                    # Laboratorio 3
├── lab5/                    # Laboratorio 5 - Web Estática con Docker
│   └── webEstaticaBasica/
│       ├── Dockerfile
│       └── index.html
├── lab6/                    # Laboratorio 6 - Terraform y Google Cloud Storage
│   ├── modules/
│   │   └── Google-Storage/
│   ├── images/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── README.md
│   ├── QUICK_START.md
│   ├── COMANDOS_REFERENCIA.md
│   └── setup.ps1
└── README.md               # Este archivo
```

---

## 🚀 Laboratorios

### Lab 1
Introducción a Cloud Computing

### Lab 3
Conceptos avanzados

### Lab 5 - Web Estática con Docker
Despliegue de una aplicación web estática usando Docker con bind mounts.

**Tecnologías:**
- Docker
- Apache HTTP Server
- Bootstrap

**Características:**
- Contenedor con Apache
- Bind mounts para desarrollo en vivo
- Interfaz web responsive

### Lab 6 - Terraform y Google Cloud Storage
Despliegue automatizado de infraestructura en Google Cloud usando Terraform.

**Tecnologías:**
- Terraform
- Google Cloud Platform
- Google Cloud Storage

**Características:**
- Infraestructura como código (IaC)
- Creación automatizada de buckets
- Gestión de objetos públicos
- Módulos reutilizables

📖 **[Ver documentación completa del Lab 6](lab6/README.md)**

---

## 🛠️ Tecnologías Utilizadas

- **Docker** - Contenedorización de aplicaciones
- **Terraform** - Infraestructura como código
- **Google Cloud Platform** - Servicios cloud
- **Git** - Control de versiones
- **PowerShell** - Automatización de scripts

---

## 📝 Requisitos Generales

- Git instalado
- Docker Desktop (para labs con Docker)
- Terraform (para labs con IaC)
- Google Cloud SDK (para labs con GCP)
- Cuenta de Google Cloud Platform

---

## 🔐 Seguridad

⚠️ **IMPORTANTE:** Este repositorio NO contiene información sensible como:
- Credenciales de Google Cloud (`gcp-identity.json`)
- Variables de Terraform con datos privados (`terraform.tfvars`)
- Claves API o tokens

Todos estos archivos están protegidos por `.gitignore`.

---

## 📖 Documentación

Cada laboratorio tiene su propia documentación en su carpeta correspondiente:
- `lab6/README.md` - Guía completa del Lab 6
- `lab6/QUICK_START.md` - Guía rápida del Lab 6
- `lab6/COMANDOS_REFERENCIA.md` - Comandos útiles

---

## 👤 Autor

**Johan Eduardo Cala Torra**  
Estudiante del Máster en Tecnologías y Aplicaciones en Ingeniería Informática  
Universidad de Almería

Email: jct576@inlumine.ual.es

---

## 📅 Curso Académico

2025-2026

---

## 📄 Licencia

Este proyecto es de uso académico para la asignatura de Cloud Computing.

---

## 🙏 Agradecimientos

- Profesores: José Joaquín Cañadas y Manuel Torres
- Universidad de Almería
- Comunidad de Cloud Computing

---

**¡Gracias por visitar este repositorio! 🚀**

