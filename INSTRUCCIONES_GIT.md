# 📚 Instrucciones para Git y GitHub

Guía paso a paso para gestionar el repositorio y subirlo a GitHub.

---

## ✅ Estado Actual del Repositorio

El repositorio Git ya está **inicializado** y tiene el **primer commit** realizado:

```
✓ Repositorio inicializado
✓ Archivos agregados
✓ Primer commit realizado
✓ Credenciales configuradas:
  - Nombre: Johan Cala Torra
  - Email: 47458063+JohanCalaT@users.noreply.github.com
```

---

## 🚀 Subir el Repositorio a GitHub

### Opción 1: Crear Repositorio Nuevo en GitHub (Recomendado)

#### Paso 1: Crear el repositorio en GitHub

1. Ve a: https://github.com/new
2. Completa:
   - **Repository name:** `CloudComputing` o `cloud-computing-labs`
   - **Description:** `Laboratorios de Cloud Computing - Universidad de Almería`
   - **Visibility:** Privado (recomendado) o Público
   - ⚠️ **NO** marques "Initialize this repository with a README"
3. Click en **Create repository**

#### Paso 2: Conectar tu repositorio local con GitHub

```powershell
# Agregar el remote (reemplaza TU-USUARIO con tu usuario de GitHub)
git remote add origin https://github.com/TU-USUARIO/CloudComputing.git

# Verificar que se agregó correctamente
git remote -v

# Subir el código a GitHub
git push -u origin master
```

**Ejemplo:**
```powershell
git remote add origin https://github.com/JohanCalaT/CloudComputing.git
git push -u origin master
```

### Opción 2: Usar GitHub CLI (gh)

Si tienes GitHub CLI instalado:

```powershell
# Crear repositorio y subirlo en un solo comando
gh repo create CloudComputing --private --source=. --remote=origin --push
```

---

## 📝 Comandos Git Básicos

### Ver el Estado

```powershell
# Ver estado actual
git status

# Ver historial de commits
git log

# Ver historial resumido
git log --oneline

# Ver cambios no confirmados
git diff
```

### Hacer Cambios

```powershell
# Agregar archivos específicos
git add archivo.txt

# Agregar todos los archivos modificados
git add .

# Hacer commit
git commit -m "Descripción del cambio"

# Agregar y hacer commit en un solo paso
git commit -am "Descripción del cambio"
```

### Sincronizar con GitHub

```powershell
# Subir cambios a GitHub
git push

# Descargar cambios de GitHub
git pull

# Ver repositorios remotos
git remote -v
```

### Ramas (Branches)

```powershell
# Ver ramas
git branch

# Crear nueva rama
git branch nombre-rama

# Cambiar a una rama
git checkout nombre-rama

# Crear y cambiar a una rama en un solo paso
git checkout -b nombre-rama

# Fusionar una rama con la actual
git merge nombre-rama

# Eliminar una rama
git branch -d nombre-rama
```

---

## 🔄 Flujo de Trabajo Recomendado

### Para Cada Laboratorio Nuevo

```powershell
# 1. Crear una rama para el nuevo lab
git checkout -b lab7

# 2. Trabajar en el laboratorio
# ... hacer cambios ...

# 3. Agregar cambios
git add .

# 4. Hacer commit
git commit -m "Lab 7: Descripción del laboratorio"

# 5. Subir la rama a GitHub
git push -u origin lab7

# 6. Fusionar con master cuando esté listo
git checkout master
git merge lab7
git push

# 7. Eliminar la rama (opcional)
git branch -d lab7
git push origin --delete lab7
```

### Para Cambios Pequeños

```powershell
# 1. Hacer cambios
# ... editar archivos ...

# 2. Ver qué cambió
git status
git diff

# 3. Agregar y hacer commit
git add .
git commit -m "Descripción breve del cambio"

# 4. Subir a GitHub
git push
```

---

## 🔐 Seguridad - Archivos Protegidos

El `.gitignore` ya está configurado para **NO subir** archivos sensibles:

### ❌ Archivos que NO se subirán a GitHub:

- `gcp-identity.json` (credenciales de Google Cloud)
- `terraform.tfvars` (variables con datos privados)
- `.terraform/` (archivos de Terraform)
- `*.tfstate` (estado de Terraform)
- Logs y archivos temporales

### ✅ Archivos que SÍ se subirán:

- `gcp-identity.json.example` (plantilla sin datos reales)
- `terraform.tfvars.example` (plantilla sin datos reales)
- Todo el código de Terraform
- Documentación
- Scripts

---

## 🛡️ Verificar Antes de Subir

**SIEMPRE** verifica qué archivos se van a subir:

```powershell
# Ver qué archivos están en staging
git status

# Ver qué archivos están siendo trackeados
git ls-files

# Verificar que archivos sensibles NO estén incluidos
git ls-files | Select-String "gcp-identity.json"
git ls-files | Select-String "terraform.tfvars"
```

Si ves archivos sensibles, **NO hagas push**. Elimínalos del staging:

```powershell
# Eliminar archivo del staging (pero mantenerlo localmente)
git rm --cached archivo-sensible.json

# Hacer commit del cambio
git commit -m "Remove sensitive file"
```

---

## 📊 Comandos Útiles

### Ver Información del Repositorio

```powershell
# Ver configuración de Git
git config --list

# Ver usuario configurado
git config user.name
git config user.email

# Ver URL del repositorio remoto
git remote get-url origin
```

### Deshacer Cambios

```powershell
# Deshacer cambios en un archivo (antes de add)
git checkout -- archivo.txt

# Deshacer el último commit (mantener cambios)
git reset --soft HEAD~1

# Deshacer el último commit (eliminar cambios)
git reset --hard HEAD~1

# Deshacer cambios en staging (después de add, antes de commit)
git reset HEAD archivo.txt
```

### Limpiar el Repositorio

```powershell
# Ver qué archivos se eliminarían
git clean -n

# Eliminar archivos no trackeados
git clean -f

# Eliminar archivos y directorios no trackeados
git clean -fd
```

---

## 🎯 Mejores Prácticas

1. **Commits frecuentes**: Haz commits pequeños y frecuentes
2. **Mensajes descriptivos**: Usa mensajes claros en los commits
3. **Verifica antes de push**: Siempre revisa qué vas a subir
4. **Usa ramas**: Para cambios grandes, usa ramas
5. **Pull antes de push**: Descarga cambios antes de subir
6. **No subas credenciales**: Verifica el .gitignore

---

## 📝 Plantillas de Mensajes de Commit

### Formato Recomendado

```
Tipo: Descripción breve (máximo 50 caracteres)

Descripción detallada (opcional)
- Punto 1
- Punto 2
```

### Tipos de Commit

- `feat:` Nueva funcionalidad
- `fix:` Corrección de bug
- `docs:` Cambios en documentación
- `style:` Formato, espacios, etc.
- `refactor:` Refactorización de código
- `test:` Agregar o modificar tests
- `chore:` Tareas de mantenimiento

### Ejemplos

```powershell
git commit -m "feat: Add Lab 6 Terraform configuration"
git commit -m "docs: Update README with deployment instructions"
git commit -m "fix: Correct bucket name in variables"
git commit -m "chore: Update .gitignore to exclude logs"
```

---

## 🆘 Solución de Problemas

### Error: "remote origin already exists"

```powershell
# Ver remotes actuales
git remote -v

# Eliminar remote existente
git remote remove origin

# Agregar el nuevo
git remote add origin https://github.com/TU-USUARIO/CloudComputing.git
```

### Error: "failed to push some refs"

```powershell
# Descargar cambios primero
git pull origin master --allow-unrelated-histories

# Luego subir
git push -u origin master
```

### Subiste un archivo sensible por error

```powershell
# 1. Eliminar del historial (¡CUIDADO!)
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch gcp-identity.json" \
  --prune-empty --tag-name-filter cat -- --all

# 2. Forzar push
git push origin --force --all

# 3. Rotar las credenciales comprometidas inmediatamente
```

---

## 📚 Recursos Adicionales

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com/)
- [Git Cheat Sheet](https://education.github.com/git-cheat-sheet-education.pdf)
- [Atlassian Git Tutorial](https://www.atlassian.com/git/tutorials)

---

## ✨ Siguiente Paso

**Sube tu repositorio a GitHub ahora:**

```powershell
# 1. Crea el repositorio en GitHub (https://github.com/new)

# 2. Conecta tu repositorio local
git remote add origin https://github.com/TU-USUARIO/CloudComputing.git

# 3. Sube el código
git push -u origin master
```

---

**¡Listo para compartir tu trabajo! 🚀**

