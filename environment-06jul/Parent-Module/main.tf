 module "rg-creation" {
  source = "../Child-Module/1azurerm_resource_group"
  c-rgs  = var.p-rgs
}
module "vnet-creation" {
  depends_on = [module.rg-creation]
  source     = "../Child-Module/2azurerm_virtual_network"
  c-vnet     = var.p-vnet

}
module "subnets-creation" {
  depends_on = [module.rg-creation, module.vnet-creation]
  source     = "../Child-Module/3azurerm_subnet"
  c-sbn      = var.p-sbn
}

module "pip-creation" {
  depends_on = [ module.rg-creation ]
  source = "../Child-Module/4azurerm_public_ip"
  c-pip = var.p-pip
}

module "bastion-creation" {
  depends_on = [ module.rg-creation,module.pip-creation,module.subnets-creation ]
  source = "../Child-Module/5.1azurerm_bastion"
  c-bas = var.p-bas
  subnetids = module.subnets-creation.subnetid
  pipids = module.pip-creation.pip-output
  
}

module "nic-creation" {
  depends_on = [ module.rg-creation,module.subnets-creation ]
  source = "../Child-Module/5azurerm_network_interface"
  c-nic = var.p-nic
  subnetid = module.subnets-creation.subnetid
}
module "nsg-creation" {
  depends_on = [ module.rg-creation ]
  source = "../Child-Module/6azurerm_network_security_group"
  c-nsg = var.p-nsg
}