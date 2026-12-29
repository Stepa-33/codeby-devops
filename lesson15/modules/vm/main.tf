data "yandex_compute_image" "this" {
  family = var.image_family
}

locals {
  subnet_id = try(var.subnet_ids_by_zone[var.zone][0], null)
}

resource "yandex_compute_instance" "this" {
  name        = var.name
  zone        = var.zone
  platform_id = var.platform_id

  resources {
    cores         = var.cores
    memory        = var.memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.this.id
      size     = var.disk_size
      type     = "network-hdd"
    }
  }

  network_interface {
    subnet_id = local.subnet_id
    nat       = var.nat
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(pathexpand(var.ssh_public_key_path))}"
  }

  lifecycle {
    precondition {
      condition     = local.subnet_id != null
      error_message = "В зоне ${var.zone} нет подсети в выбранной VPC."
    }
  }
}