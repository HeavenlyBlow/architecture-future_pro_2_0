terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.221.0"
    }
  }
}

data "yandex_compute_image" "os" {
  family = var.image_family
}

resource "yandex_compute_disk" "data" {
  name   = "${var.name}-data"
  type   = var.disk_type
  zone   = var.zone
  size   = var.data_disk_size_gb
  labels = var.labels
}

resource "yandex_compute_instance" "this" {
  name        = var.name
  hostname    = var.name
  platform_id = var.platform_id
  zone        = var.zone
  labels      = var.labels

  resources {
    cores         = var.cores
    memory        = var.memory_gb
    core_fraction = var.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.os.id
      size     = var.boot_disk_size_gb
      type     = var.disk_type
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.public_ip
  }

  secondary_disk {
    disk_id = yandex_compute_disk.data.id
  }

  metadata = {
    ssh-keys = "${var.user_name}:${trimspace(var.ssh_public_key)}"
  }
}
