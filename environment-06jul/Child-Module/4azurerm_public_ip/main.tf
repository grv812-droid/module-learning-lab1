resource "azurerm_public_ip" "pip-lalacompany" {
  for_each = var.c-pip
  name = each.value.name
  location = each.value.location
  resource_group_name = each.value.gorup
  allocation_method = each.value.method
}
