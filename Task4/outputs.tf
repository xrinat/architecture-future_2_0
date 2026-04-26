output "network_id" {
  description = "ID созданной сети"
  value       = yandex_vpc_network.main.id
}

output "public_subnet_id" {
  description = "ID публичной подсети"
  value       = yandex_vpc_subnet.public.id
}

output "private_subnet_id" {
  description = "ID приватной подсети"
  value       = yandex_vpc_subnet.private.id
}

output "vm_private_ips" {
  description = "Внутренние IP виртуальных машин"
  value = {
    for name, vm in yandex_compute_instance.vm :
    name => vm.network_interface[0].ip_address
  }
}

output "vm_public_ips" {
  description = "Публичные IP виртуальных машин, если они выданы"
  value = {
    for name, vm in yandex_compute_instance.vm :
    name => try(vm.network_interface[0].nat_ip_address, null)
  }
}

output "analytics_bucket_name" {
  description = "Bucket для аналитических данных"
  value       = yandex_storage_bucket.analytics_bucket.bucket
}
