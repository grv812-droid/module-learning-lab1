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