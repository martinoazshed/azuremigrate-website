# Create Resource Group
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# Create Azure Static Web App
resource "azurerm_static_web_app" "main" {
  name                = var.static_web_app_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku_tier            = var.sku_tier
  sku_size            = var.sku_tier
  tags                = var.tags
}

# Optional: Add custom domain (requires manual DNS verification in Azure Portal)
# Uncomment after initial deployment and DNS is configured
# resource "azurerm_static_web_app_custom_domain" "main" {
#   count               = var.custom_domain != "" ? 1 : 0
#   static_web_app_id   = azurerm_static_web_app.main.id
#   domain_name         = var.custom_domain
#   validation_type     = "cname-delegation"
# }

# Optional: Add www subdomain
# resource "azurerm_static_web_app_custom_domain" "www" {
#   count               = var.custom_domain != "" ? 1 : 0
#   static_web_app_id   = azurerm_static_web_app.main.id
#   domain_name         = "www.${var.custom_domain}"
#   validation_type     = "cname-delegation"
# }
