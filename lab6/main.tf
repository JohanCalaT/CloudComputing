# Archivo principal de Terraform
# Llama al módulo de Google Cloud Storage

terraform {
  required_version = ">= 1.0"
  
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

# Módulo de Google Cloud Storage
# Crea un bucket y sube las imágenes de las portadas de libros
module "google_storage" {
  source = "./modules/Google-Storage"
  
  # Credenciales y proyecto
  gcp_credentials_file = var.gcp_credentials_file
  gcp_project_id       = var.gcp_project_id
  gcp_region           = var.gcp_region
  
  # Configuración del bucket
  bucket_name     = var.bucket_name
  bucket_location = var.bucket_location
  storage_class   = var.storage_class
  
  # Ruta a las imágenes
  images_path = var.images_path
}

