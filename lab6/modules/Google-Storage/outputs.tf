# Outputs del módulo Google Cloud Storage
# Estos valores se pueden usar en otros módulos o mostrar al usuario

output "bucket_name" {
  description = "Nombre del bucket creado"
  value       = google_storage_bucket.book_images_bucket.name
}

output "bucket_url" {
  description = "URL del bucket"
  value       = google_storage_bucket.book_images_bucket.url
}

output "bucket_self_link" {
  description = "Self link del bucket"
  value       = google_storage_bucket.book_images_bucket.self_link
}

output "image_una_historia_espana_url" {
  description = "URL pública de la imagen 'Una historia de España'"
  value       = "https://storage.googleapis.com/${google_storage_bucket.book_images_bucket.name}/${google_storage_bucket_object.image_una_historia_espana.name}"
}

output "image_enigma_habitacion_url" {
  description = "URL pública de la imagen 'El enigma de la habitación 622'"
  value       = "https://storage.googleapis.com/${google_storage_bucket.book_images_bucket.name}/${google_storage_bucket_object.image_enigma_habitacion.name}"
}

output "all_image_urls" {
  description = "Todas las URLs de las imágenes"
  value = {
    una_historia_de_espana      = "https://storage.googleapis.com/${google_storage_bucket.book_images_bucket.name}/${google_storage_bucket_object.image_una_historia_espana.name}"
    el_enigma_de_la_habitacion_622 = "https://storage.googleapis.com/${google_storage_bucket.book_images_bucket.name}/${google_storage_bucket_object.image_enigma_habitacion.name}"
  }
}

