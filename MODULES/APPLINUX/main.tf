module "RGDATAREAD" {
 source = "../RGDATAREAD"
}

resource "azurerm_service_plan" "Linuxasp" {
  name                = var.linuxaspname
  resource_group_name = module.RGDATAREAD.rgdetails_name
  location            = module.RGDATAREAD.rgdetails_location
  os_type             = "Linux"
  sku_name            = "P1v2"
}

resource "azurerm_linux_web_app" "Linuxapp" {
  for_each            = toset(var.linuxappname)
  name                = each.key
  resource_group_name = module.RGDATAREAD.rgdetails_name
  location            = module.RGDATAREAD.rgdetails_location
  service_plan_id     = azurerm_service_plan.Linuxasp.id

  site_config {}
}