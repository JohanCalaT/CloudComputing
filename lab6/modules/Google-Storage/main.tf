# Configuración de recursos de Google Cloud Storage
# Este módulo crea un bucket y sube las imágenes de las portadas de libros

# Crear el bucket de Google Cloud Storage
resource "google_storage_bucket" "book_images_bucket" {
  name          = var.bucket_name
  location      = var.bucket_location
  storage_class = var.storage_class
  
  # Hacer el bucket público
  uniform_bucket_level_access = false
  
  # Configuración de versionado (opcional)
  versioning {
    enabled = false
  }
  
  # Configuración de ciclo de vida (opcional)
  lifecycle_rule {
    action {
      type = "Delete"
    }
    condition {
      age = 365  # Eliminar objetos después de 365 días
    }
  }
  
  # Prevenir destrucción accidental
  force_destroy = true  # Cambiar a false en producción
  
  labels = {
    environment = "lab"
    project     = "cloud-computing"
    managed_by  = "terraform"
  }
}

# Subir imagen 1: Una historia de España
resource "google_storage_bucket_object" "image_una_historia_espana" {
  name   = "una_historia_de_espana"
  bucket = google_storage_bucket.book_images_bucket.name
  source = "${var.images_path}/una_historia_de_espana.jpg"
  
  # Tipo de contenido
  content_type = "image/jpeg"
  
  # Metadata opcional
  metadata = {
    book_title  = "Una historia de España"
    book_author = "Arturo Pérez-Reverte"
  }
}

# Hacer pública la imagen 1
resource "google_storage_object_access_control" "image_una_historia_espana_public" {
  object = google_storage_bucket_object.image_una_historia_espana.name
  bucket = google_storage_bucket.book_images_bucket.name
  role   = "READER"
  entity = "allUsers"
}

# Subir imagen 2: El enigma de la habitación 622
resource "google_storage_bucket_object" "image_enigma_habitacion" {
  name   = "el_enigma_de_la_habitacion_622"
  bucket = google_storage_bucket.book_images_bucket.name
  source = "${var.images_path}/el_enigma_de_la_habitacion_622.jpg"
  
  # Tipo de contenido
  content_type = "image/jpeg"
  
  # Metadata opcional
  metadata = {
    book_title  = "El enigma de la habitación 622"
    book_author = "Joël Dicker"
  }
}

# Hacer pública la imagen 2
resource "google_storage_object_access_control" "image_enigma_habitacion_public" {
  object = google_storage_bucket_object.image_enigma_habitacion.name
  bucket = google_storage_bucket.book_images_bucket.name
  role   = "READER"
  entity = "allUsers"
}

