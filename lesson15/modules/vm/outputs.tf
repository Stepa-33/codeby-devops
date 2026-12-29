output "name" {
  value = yandex_compute_instance.this.name
}

output "zone" {
  value = yandex_compute_instance.this.zone
}

output "subnet_id" {
  value = local.subnet_id
}

output "internal_ip" {
  value = yandex_compute_instance.this.network_interface[0].ip_address
}

output "external_ip" {
  value = yandex_compute_instance.this.network_interface[0].nat_ip_address
}