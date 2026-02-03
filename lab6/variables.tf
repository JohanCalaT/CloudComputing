# Variables principales del proyecto

variable "gcp_credentials_file" {
  description = "Ruta al archivo JSON de credenciales de Google Cloud Service Account"
  type        = string
  default     = "./gcp-identity.json"
}

variable "gcp_project_id" {
  description = "ID del proyecto de Google Cloud (ej: cloud-computing-labs-484114)"
  type        = string
}

variable "gcp_region" {
  description = "Región de Google Cloud donde se desplegarán los recursos"
  type        = string
  default     = "us-central1"
}

variable "bucket_name" {
  description = "Nombre único del bucket de Google Cloud Storage (debe ser globalmente único)"
  type        = string
}

variable "bucket_location" {
  description = "Ubicación del bucket (US, EU, ASIA o región específica)"
  type        = string
  default     = "US"
}

variable "storage_class" {
  description = "Clase de almacenamiento (STANDARD, NEARLINE, COLDLINE, ARCHIVE)"
  type        = string
  default     = "STANDARD"
}

variable "images_path" {
  description = "Ruta local a la carpeta que contiene las imágenes de las portadas"
  type        = string
  default     = "./images"
}

