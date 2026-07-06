output "subnetid" {
  value = {
    for k,v in azurerm_subnet.sn-lalacompany : k=> v.id
  }
}
