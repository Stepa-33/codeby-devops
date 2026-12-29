variable "name" { type = string }
variable "zone" { type = string }

variable "subnet_ids_by_zone" {
  type        = map(list(string))
  description = "Zone => subnet IDs (output of the subnets-data module)"
}

variable "image_family" {
  type    = string
  default = "ubuntu-2204-lts"
}

variable "platform_id" {
  type    = string
  default = "standard-v3"
}

variable "cores" {
  type    = number
  default = 2
}

variable "memory" {
  type    = number
  default = 2
}

variable "core_fraction" {
  type    = number
  default = 20
}

variable "disk_size" {
  type    = number
  default = 10
}

variable "nat" {
  type    = bool
  default = true
}

variable "ssh_user" {
  type    = string
  default = "ubuntu"
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/id_ed25519.pub"
}