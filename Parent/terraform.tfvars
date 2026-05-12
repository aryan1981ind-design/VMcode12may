rg_parent = {
  rg1 = {
    rg_name  = "testrg"
    location = "eastus"

  }
  rg2 = {
    rg_name  = "testrg2"
    location = "eastus"
} }

nsg_parent = {
  nsg1 = {
    nsg_name = "nsg"
    location = "eastus"
    rg_name  = "testrg"
    security = {
      secrule1 = {
        name                       = "test123"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    } }
} }
#  vnet_parent = {
#  vnet1 = {
#   vnet_name                = "firstvnet"
#   location            = "eastus"
#   rg_name = "testrg"
#   ip_adress      = ["10.0.0.0/16"]
#  }
# }} }

vnet_parent = {
  vnet1 = {
    vnet_name = "vnet1"
    location  = "eastus"
    rg_name   = "testrg"
    ip_adress = ["10.0.0.0/24"]
  }
}

subnet_parent = {
  subnet1 = {
    subnet_name          = "subnet1"
    rg_name              = "testrg"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.0.0.10/24"]
  }
}

nic_parent = {

    nic1 = {
    nic_name = "nic1"
     location = "eastus" 
     rg_name = "testrg" 
     data_name = "firstdata"
     virtual_network_name = "vnet1"
     pip_name = "pipname"
     ip = {
        "ip1" = {
        ip_name = "nicip"
       pvt_ip = "Static"
        }}
    }
}

pip_parent = {
    pip1 = {
    pip_name = "pipname"
      rg_name = "testrg"
      location = "eastus"
      allocation_method = "Dynamic"
}
}

vm_parent = {
  vm1 = {
    vm_name = "firstvm"
      rg_name  = "testrg"
      location = "eastus"
      size = "Standard_DS1_v2"
      admin_username = "Manishvm"
      admin_password = "Manish@123"
      nic_name = "nic1"
  }}