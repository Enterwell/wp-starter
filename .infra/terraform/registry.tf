# Lets the Web App pull its image with its own identity, so no registry password is needed.
# The registry already exists, Terraform doesn't create or change it.
resource "azurerm_role_assignment" "acr_pull" {
  scope                = "/subscriptions/${var.subscription_id}/resourceGroups/${var.container_registry_resource_group}/providers/Microsoft.ContainerRegistry/registries/${var.container_registry_name}"
  role_definition_name = "AcrPull"
  principal_id         = azurerm_linux_web_app.main.identity[0].principal_id
  principal_type       = "ServicePrincipal"

  # The identity is brand new on the first run and Azure may not find it yet
  skip_service_principal_aad_check = true
}
