variable "vnet_child" {
    type = map(object({
      vnet_name = string
      location = string 
      rg_name = string 
      ip_adress = list (string)
    }))
  
}