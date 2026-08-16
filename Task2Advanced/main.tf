module "vm" {
  source = "../Task1Advanced/modules/vm"

  name              = var.name
  cores             = var.cores
  memory_gb         = var.memory_gb
  data_disk_size_gb = var.data_disk_size_gb
  zone              = var.zone
  subnet_id         = var.subnet_id
  ssh_public_key    = var.ssh_public_key
  public_ip         = var.public_ip

  labels = {
    environment = var.environment
    project     = "future-2-0"
    managed-by  = "terraform"
  }
}

