p-rgs = { rg-dev = "West us" }
p-vnet = {
  vnet1 = {
    name          = "vnet-dev"
    location      = "westus"
    group         = "rg-dev"
    address_space = ["10.0.0.0/16"]
  }
}

p-sbn = {
  subnet1 = {
    name         = "subnet-pool-netflix"
    group        = "rg-dev"
    network_name = "vnet-dev"
    prefixes     = ["10.0.0.0/24"]
  }
  subnet2 = {
    name         = "subnet-pool-starbucks"
    group        = "rg-dev"
    network_name = "vnet-dev"
    prefixes     = ["10.0.1.0/24"]
  }
  subnet3 = {
    name         = "AzureBastionSubnet"
    group        = "rg-dev"
    network_name = "vnet-dev"
    prefixes     = ["10.0.2.0/24"]
  }

}
p-pip = {
  pip1={
    name="pipforbastion"
    location="west us"
    gorup="rg-dev"
    method="Static"

  }
}

p-bas = {
  bastion={
    name="bastionforlalacompany"
    location="west us"
    group="rg-dev"
    ipname="ip-config-for-bastion"
    subnetname="subnet3"
    pipname="pip1"
  }
}