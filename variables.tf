variable "vm_size" {
  type        = string
  description = "VM_Size"
  default     = "Standard_B1s"
}

variable "ssh_source_ip" {
  type        = string
  description = "SSH_Source_IP"
}
variable "ssh_public_key" {
  type        = string
  description = "SSH_Public_Key"
}
