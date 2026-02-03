# Variables para el módulo de Google Cloud Storage

variable "gcp_credentials_file" {
  description = "Ruta al archivo JSON de credenciales de Google Cloud"
  type        = string
}

variable "gcp_project_id" {
  description = "ID del proyecto de Google Cloud"
  type        = string
}

variable "gcp_region" {
  description = "Región de Google Cloud"
  type        = string
  default     = "us-central1"
}

variable "bucket_name" {
  description = "Nombre del bucket de Google Cloud Storage"
  type        = string
}

variable "bucket_location" {
  description = "Ubicación del bucket (región o multi-región)"
  type        = string
  default     = "US"
}

variable "storage_class" {
  description = "Clase de almacenamiento del bucket"
  type        = string
  default     = "STANDARD"
}

variable "images_path" {
  description = "Ruta local a la carpeta de imágenes"
  type        = string
}

