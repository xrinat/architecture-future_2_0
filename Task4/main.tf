terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.120"
    }
  }
}

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

data "yandex_compute_image" "ubuntu" {
  family = var.vm_image_family
}

resource "yandex_vpc_network" "main" {
  name = "${var.project_name}-network"
}

resource "yandex_vpc_gateway" "nat_gateway" {
  name = "${var.project_name}-nat-gateway"

  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "private_route" {
  name       = "${var.project_name}-private-route"
  network_id = yandex_vpc_network.main.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat_gateway.id
  }
}

resource "yandex_vpc_subnet" "public" {
  name           = "${var.project_name}-public-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.public_subnet_cidr]
}

resource "yandex_vpc_subnet" "private" {
  name           = "${var.project_name}-private-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.private_subnet_cidr]
  route_table_id = yandex_vpc_route_table.private_route.id
}

resource "yandex_vpc_security_group" "app_sg" {
  name       = "${var.project_name}-app-sg"
  network_id = yandex_vpc_network.main.id

  ingress {
    description    = "SSH access"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = var.admin_cidrs
  }

  ingress {
    description    = "HTTP access"
    protocol       = "TCP"
    port           = 80
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description    = "HTTPS access"
    protocol       = "TCP"
    port           = 443
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description    = "Outbound traffic"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_compute_disk" "data_disk" {
  for_each = var.vm_configs

  name = "${var.project_name}-${each.key}-data-disk"
  type = "network-hdd"
  zone = var.zone
  size = each.value.data_disk_size
}

resource "yandex_compute_instance" "vm" {
  for_each = var.vm_configs

  name        = "${var.project_name}-${each.key}"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = each.value.cores
    memory        = each.value.memory
    core_fraction = 50
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = each.value.boot_disk_size
      type     = "network-hdd"
    }
  }

  secondary_disk {
    disk_id     = yandex_compute_disk.data_disk[each.key].id
    auto_delete = false
  }

  network_interface {
    subnet_id          = each.value.public_ip ? yandex_vpc_subnet.public.id : yandex_vpc_subnet.private.id
    nat                = each.value.public_ip
    security_group_ids = [yandex_vpc_security_group.app_sg.id]
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }
}

resource "yandex_storage_bucket" "analytics_bucket" {
  bucket        = var.analytics_bucket_name
  acl           = "private"
  folder_id     = var.folder_id
  force_destroy = false

  tags = {
    project = var.project_name
    purpose = "analytics-data"
  }
}
