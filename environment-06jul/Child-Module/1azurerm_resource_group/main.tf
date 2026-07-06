resource "azurerm_resource_group" "rg-lalacompnay" {
    for_each = var.c-rgs
    name = each.key
    location = each.value
}
