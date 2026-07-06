output "pip-output" {
  value = {
    for k,v in azurerm_public_ip.pip-lalacompany : k=>v.id
  }
}
