output "network_id" {
  value = data.yandex_vpc_network.this.id
}

output "subnets" {
  value = {
    for s in local.subnets : s.subnet_id => {
      name = s.name
      zone = s.zone
      cidr = s.v4_cidr_blocks
    }
  }
}

output "subnet_ids_by_zone" {
  value = {
    for z in local.zones : z => [for s in local.subnets : s.subnet_id if s.zone == z]
  }
}