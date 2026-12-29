data "yandex_vpc_network" "this" {
  name = var.network_name
}

data "yandex_vpc_subnet" "this" {
  for_each  = toset(data.yandex_vpc_network.this.subnet_ids)
  subnet_id = each.value
}

locals {
  subnets = values(data.yandex_vpc_subnet.this)
  zones   = distinct([for s in local.subnets : s.zone])
}