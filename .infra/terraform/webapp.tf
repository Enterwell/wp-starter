resource "azurerm_service_plan" "main" {
  name                = "${local.name}-plan"
  resource_group_name = data.azurerm_resource_group.main.name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.app_service_sku
  tags                = local.tags
}

resource "azurerm_linux_web_app" "main" {
  name                    = local.name
  resource_group_name     = data.azurerm_resource_group.main.name
  location                = var.location
  service_plan_id         = azurerm_service_plan.main.id
  https_only              = true
  client_affinity_enabled = false
  tags                    = local.tags

  # Only the pipeline deploys, so password logins are off
  ftp_publish_basic_authentication_enabled       = false
  webdeploy_publish_basic_authentication_enabled = false

  # Used to pull the image from the registry (registry.tf)
  identity {
    type = "SystemAssigned"
  }

  site_config {
    always_on                               = true
    http2_enabled                           = true
    ftps_state                              = "Disabled"
    minimum_tls_version                     = "1.2"
    container_registry_use_managed_identity = true

    application_stack {
      docker_registry_url = "https://${var.container_registry_name}.azurecr.io"
      docker_image_name   = "${var.project_name}:${var.environment}"
    }
  }

  # Environment variables of the container
  app_settings = {
    WEBSITES_PORT = "80"
    # Keeps /home, and the uploads in it, between deploys
    WEBSITES_ENABLE_APP_SERVICE_STORAGE = "true"

    WP_DB_HOST     = azurerm_mysql_flexible_server.main.fqdn
    WP_DB_NAME     = azurerm_mysql_flexible_database.main.name
    WP_DB_USER     = azurerm_mysql_flexible_server.main.administrator_login
    WP_DB_PASSWORD = random_password.mysql.result
    WP_DB_SSL      = "true"

    # WordPress uses this domain and nginx redirects the azurewebsites.net address to it
    EW_SITE_DOMAIN = var.custom_domain_certificate ? var.custom_domain : ""
  }

  # Container output, shown in the Azure Portal under Log stream
  logs {
    http_logs {
      file_system {
        retention_in_days = 7
        retention_in_mb   = 35
      }
    }
  }

  lifecycle {
    # Deleting the Web App would also delete the uploads
    prevent_destroy = true

    # The Deploy stage of the pipeline sets the image of each build
    ignore_changes = [site_config[0].application_stack[0].docker_image_name]
  }
}
