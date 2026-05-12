variable "rg_parent" {}
variable "nsg_parent" {}
# variable "vnet_parent" {
#     type = map(object({
#       vnet_name = string
#       location = string 
#       rg_name = string 
#       ip_adress = list (string)
#     }))
  
# }
variable "vnet_parent" { 
}
variable "subnet_parent" {
  
}
variable "nic_parent" {
  
}

variable "pip_parent" {
  
}
variable "vm_parent"{}
  
