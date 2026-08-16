variable "name" {
  description = "Имя виртуальной машины."
  type        = string
}

variable "cores" {
  description = "Количество виртуальных ядер."
  type        = number
}

variable "memory_gb" {
  description = "Объём RAM в ГБ."
  type        = number
}

variable "data_disk_size_gb" {
  description = "Размер подключаемого диска в ГБ."
  type        = number
}

variable "zone" {
  description = "Зона доступности."
  type        = string
}

variable "subnet_id" {
  description = "ID подсети выбранного окружения."
  type        = string
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ. Закрытый ключ передавать запрещено."
  type        = string
  sensitive   = true
}

variable "public_ip" {
  description = "Создавать ли публичный IP."
  type        = bool
  default     = false
}

variable "environment" {
  description = "Название окружения."
  type        = string

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Допустимые окружения: dev, stage, prod."
  }
}

