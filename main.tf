module "resource_group" {
  source = "../RG_Module"

  rgs = var.rgs
}

module "virtual_network" {
  source = "../Vnet_module"

  vnets = var.vnets

  depends_on = [
    module.resource_group
  ]
}

module "subnet" {
  source = "../Subnet_module"

  subnets = var.subnets

  depends_on = [
    module.virtual_network
  ]
}

module "pip" {
  source = "../Public_ip_module"

  pips = var.pips

  depends_on = [
    module.subnet
  ]
}
