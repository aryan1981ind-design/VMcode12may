variable "nic_child" {
    type = map(object({
     nic_name = string
     location = string 
     rg_name = string 
     data_name = string
     virtual_network_name = string
          pip_name = string
     
     ip = map(object({
       ip_name = string
       pvt_ip = string
     }))
    }))
 
  }
