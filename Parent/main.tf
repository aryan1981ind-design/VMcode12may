module "RG" {
  source = "../Child/1RG"
  rg_child = var.rg_parent
}

module "NSG" {
depends_on = [module.RG]
 source = "../Child/2NSG" 
 nsg_child = var.nsg_parent

}

# module "VNET" {
#   depends_on = [module.RG]
#   source = "../Child/3VNET"
#   vnet_child = var.vnet_parent
# }

module "vnet" {
  depends_on = [ module.NSG ]
  source = "../Child/3VNET"
vnet_child = var.vnet_parent
  
}

module "subnet" {
  source = "../Child/4SUBNET"
  subnet_child = var.subnet_parent
  depends_on = [ module.vnet ]
}

module "nic" {
source = "../Child/5NIC"
nic_child = var.nic_parent
depends_on = [module.subnet]
}

module "pip" {
  source = "../Child/6PIP"
  pip_child = var.pip_parent
  depends_on = [ module.nic ]
  
}

module "vm" {
  source = "../Child/7VM"
  vm_child = var.vm_parent
  depends_on = [module.pip]
}
