terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.221.0"
    }
  }
}

provider "yandex" {
  zone = var.zone
}

variable "name" { type = string }
variable "cores" { type = number }
variable "memory_gb" { type = number }
variable "data_disk_size_gb" { type = number }
variable "zone" { type = string }
variable "subnet_id" { type = string }
variable "ssh_public_key" {
  type      = string
  sensitive = true
}
variable "public_ip" { type = bool }

module "vm" {
  source = "../../modules/vm"

  name              = var.name
  cores             = var.cores
  memory_gb         = var.memory_gb
  data_disk_size_gb = var.data_disk_size_gb
  zone              = var.zone
  subnet_id         = var.subnet_id
  ssh_public_key    = var.ssh_public_key
  public_ip         = var.public_ip

  labels = {
    environment = "stage"
    project     = "future-2-0"
  }
}

output "vm_id" { value = module.vm.vm_id }
output "vm_name" { value = module.vm.vm_name }
output "internal_ip_address" { value = module.vm.internal_ip_address }
output "external_ip_address" { value = module.vm.external_ip_address }
output "data_disk_id" { value = module.vm.data_disk_id }
