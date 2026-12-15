variable "resource_group_name" {
  type        = string
  description = "Group"
}

variable "location" {
  type        = string
  description = "location"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Vnet"
}
variable "prefix" {
  type        = string
  description = "Prefix"
}
variable "subnet_address_prefixes" {
  type        = list(string)
  description = "subnet_address_prefixes"
}
variable "ssh_source_ip" {
  type        = string
  description = "ssh_source_ip"
}
