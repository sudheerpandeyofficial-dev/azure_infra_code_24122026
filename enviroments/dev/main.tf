module "resource_group" {

  source         = "../../modules/azurerm_resource_group"
  resource_group = var.resource_group

}

module "virtual_network" {

  source          = "../../modules/azurerm_virtual_network"
  depends_on      = [module.resource_group]
  virtual_network = var.virtual_network

}

module "subnet" {

  source     = "../../modules/azurerm_subnet"
  depends_on = [module.virtual_network]
  subnet     = var.subnet

}

module "public_ip" {

  source     = "../../modules/azurerm_publicIP"
  depends_on = [module.resource_group]
  pip        = var.linux_vm

}

module "linux_vm" {

  source     = "../../modules/azurerm_linux_machin"
  depends_on = [module.subnet, module.public_ip]
  vm         = var.linux_vm
  pip_id     = module.public_ip.pip_id

}