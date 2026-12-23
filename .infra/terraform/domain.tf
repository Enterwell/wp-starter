# Custom domain and its free HTTPS certificate, which Azure renews by itself.
# Both need DNS records first, see "Add a domain" in the README.
resource "azurerm_app_service_custom_hostname_binding" "main" {
  count = var.custom_domain == "" ? 0 : 1

  hostname            = var.custom_domain
  app_service_name    = azurerm_linux_web_app.main.name
  resource_group_name = data.azurerm_resource_group.main.name

  # Set by the certificate binding below
  lifecycle {
    ignore_changes = [ssl_state, thumbprint]
  }
}

resource "azurerm_app_service_managed_certificate" "main" {
  count = var.custom_domain_certificate ? 1 : 0

  custom_hostname_binding_id = azurerm_app_service_custom_hostname_binding.main[0].id
  tags                       = local.tags
}

resource "azurerm_app_service_certificate_binding" "main" {
  count = var.custom_domain_certificate ? 1 : 0

  hostname_binding_id = azurerm_app_service_custom_hostname_binding.main[0].id
  certificate_id      = azurerm_app_service_managed_certificate.main[0].id
  ssl_state           = "SniEnabled"
}
