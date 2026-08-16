variable "name" {
  description = "Имя виртуальной машины и подключаемого диска."
  type        = string

  validation {
    condition     = length(var.name) >= 3
    error_message = "Имя виртуальной машины должно содержать не менее трёх символов."
  }
}

variable "cores" {
  description = "Количество виртуальных ядер."
  type        = number

  validation {
    condition     = var.cores > 0
    error_message = "Количество ядер должно быть больше нуля."
  }
}

variable "memory_gb" {
  description = "Объём оперативной памяти в ГБ."
  type        = number

  validation {
    condition     = var.memory_gb > 0
    error_message = "Объём RAM должен быть больше нуля."
  }
}

variable "core_fraction" {
  description = "Гарантированная доля CPU в процентах."
  type        = number
  default     = 100
}

variable "platform_id" {
  description = "Платформа вычислительных ресурсов Yandex Cloud."
  type        = string
  default     = "standard-v3"
}

variable "zone" {
  description = "Зона доступности виртуальной машины и диска."
  type        = string
}

variable "subnet_id" {
  description = "Идентификатор подсети."
  type        = string
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ пользователя виртуальной машины."
  type        = string
  sensitive   = true
}

variable "user_name" {
  description = "Имя пользователя Linux для SSH-доступа."
  type        = string
  default     = "ubuntu"
}

variable "image_family" {
  description = "Семейство образов для загрузочного диска."
  type        = string
  default     = "ubuntu-2204-lts"
}

variable "boot_disk_size_gb" {
  description = "Размер загрузочного диска в ГБ."
  type        = number
  default     = 20
}

variable "data_disk_size_gb" {
  description = "Размер подключаемого диска с данными в ГБ."
  type        = number

  validation {
    condition     = var.data_disk_size_gb > 0
    error_message = "Размер подключаемого диска должен быть больше нуля."
  }
}

variable "disk_type" {
  description = "Тип загрузочного и подключаемого дисков."
  type        = string
  default     = "network-ssd"
}

variable "public_ip" {
  description = "Создавать ли публичный IP-адрес."
  type        = bool
  default     = false
}

variable "labels" {
  description = "Дополнительные метки ресурсов."
  type        = map(string)
  default     = {}
}

