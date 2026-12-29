module "subnets" {
  source       = "./modules/subnets-data"
  network_name = var.network_name
}

module "vm" {
  source             = "./modules/vm"
  name               = var.vm_name
  zone               = var.zone
  subnet_ids_by_zone = module.subnets.subnet_ids_by_zone
}