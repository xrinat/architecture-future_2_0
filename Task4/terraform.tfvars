cloud_id  = "b1ga90e43dmvau1fiaf8"
folder_id = "b1guve4476ens05a9buv"
zone      = "ru-central1-a"

project_name = "future-20"

public_subnet_cidr  = "10.10.1.0/24"
private_subnet_cidr = "10.10.2.0/24"

admin_cidrs = ["0.0.0.0/0"]

ssh_user       = "ubuntu"
ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINoaaMYxJi3fXUXecFdsxdN48xWXJAXqnlVqAoWyYD5t future-20"
vm_image_family = "ubuntu-2404-lts"

analytics_bucket_name = "future-20-analytics-data"

vm_configs = {
  gateway = {
    cores          = 2
    memory         = 2
    boot_disk_size = 20
    data_disk_size = 20
    public_ip      = true
  }

  analytics = {
    cores          = 4
    memory         = 8
    boot_disk_size = 30
    data_disk_size = 100
    public_ip      = false
  }

  integration = {
    cores          = 2
    memory         = 4
    boot_disk_size = 30
    data_disk_size = 50
    public_ip      = false
  }
}
