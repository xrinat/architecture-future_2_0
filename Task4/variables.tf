variable "cloud_id" {
  description = "ID облака в Yandex Cloud"
  type        = string
}

variable "folder_id" {
  description = "ID каталога в Yandex Cloud"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "project_name" {
  description = "Префикс для ресурсов"
  type        = string
  default     = "future-20"
}

variable "public_subnet_cidr" {
  description = "CIDR публичной подсети"
  type        = string
  default     = "10.10.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR приватной подсети"
  type        = string
  default     = "10.10.2.0/24"
}

variable "admin_cidrs" {
  description = "Адреса, с которых разрешен SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ssh_user" {
  description = "Пользователь для SSH"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ"
  type        = string
}

variable "vm_image_family" {
  description = "Семейство публичного образа для VM"
  type        = string
  default     = "ubuntu-2404-lts"
}

variable "analytics_bucket_name" {
  description = "Имя bucket для аналитических данных"
  type        = string
}

variable "vm_configs" {
  description = "Настройки виртуальных машин"
  type = map(object({
    cores          = number
    memory         = number
    boot_disk_size = number
    data_disk_size = number
    public_ip      = bool
  }))
}
