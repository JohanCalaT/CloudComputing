# Outputs principales del proyecto
# Muestra información importante después del despliegue

output "bucket_name" {
  description = "Nombre del bucket creado en Google Cloud Storage"
  value       = module.google_storage.bucket_name
}

output "bucket_url" {
  description = "URL del bucket en Google Cloud Storage"
  value       = module.google_storage.bucket_url
}

output "image_urls" {
  description = "URLs públicas de las imágenes subidas"
  value       = module.google_storage.all_image_urls
}

output "image_una_historia_espana_url" {
  description = "URL pública de 'Una historia de España'"
  value       = module.google_storage.image_una_historia_espana_url
}

output "image_enigma_habitacion_url" {
  description = "URL pública de 'El enigma de la habitación 622'"
  value       = module.google_storage.image_enigma_habitacion_url
}

output "summary" {
  description = "Resumen del despliegue"
  value = <<-EOT
  
  ========================================
  DESPLIEGUE COMPLETADO EXITOSAMENTE
  ========================================
  
  Bucket creado: ${module.google_storage.bucket_name}
  
  URLs de las imágenes:
  - Una historia de España: ${module.google_storage.image_una_historia_espana_url}
  - El enigma de la habitación 622: ${module.google_storage.image_enigma_habitacion_url}
  
  Puedes acceder a las imágenes directamente desde tu navegador usando las URLs anteriores.
  
  ========================================
  EOT
}

