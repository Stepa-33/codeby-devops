variable "zone" {
  default = "ru-central1-a"
}
variable "name_prefix" {
  default = "cfg1"
}
variable "public_cidr" {
  default = "10.200.1.0/24"
}
variable "private_cidr" {
  default = "10.200.2.0/24"
}
variable "ssh_public_key_path" {
  default = "~/.ssh/id_ed25519.pub"
}
variable "ssh_private_key_path" {
  default = "~/.ssh/id_ed25519"
}