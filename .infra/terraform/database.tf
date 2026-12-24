resource "random_password" "mysql" {
  length           = 32
  min_lower        = 2
  min_upper        = 2
  min_numeric      = 2
  min_special      = 2
  override_special = "-_.~"
}

# Accepts only encrypted connections, which is Azure's default (WP_DB_SSL in webapp.tf)
resource "azurerm_mysql_flexible_server" "main" {
  name                   = "${local.name}-mysql"
  resource_group_name    = data.azurerm_resource_group.main.name
  location               = var.location
  administrator_login    = "wpadmin"
  administrator_password = random_password.mysql.result
  sku_name               = var.mysql_sku
  version                = "8.4"
  backup_retention_days  = 7
  tags                   = local.tags

  storage {
    size_gb           = 20
    auto_grow_enabled = true
  }

  lifecycle {
    prevent_destroy = true

    # Azure picks the zone itself
    ignore_changes = [zone]
  }
}

resource "azurerm_mysql_flexible_database" "main" {
  name                = "wordpress"
  resource_group_name = data.azurerm_resource_group.main.name
  server_name         = azurerm_mysql_flexible_server.main.name
  charset             = "utf8mb4"
  collation           = "utf8mb4_unicode_ci"

  lifecycle {
    prevent_destroy = true
  }
}

# 0.0.0.0 is Azure's notation for "services running in Azure", such as the Web App
resource "azurerm_mysql_flexible_server_firewall_rule" "azure_services" {
  name                = "azure-services"
  resource_group_name = data.azurerm_resource_group.main.name
  server_name         = azurerm_mysql_flexible_server.main.name
  start_ip_address    = "0.0.0.0"
  end_ip_address      = "0.0.0.0"
}

# Temporary access from a computer, for example to import a database
resource "azurerm_mysql_flexible_server_firewall_rule" "clients" {
  for_each = var.mysql_client_ips == "none" ? [] : toset(split(",", replace(var.mysql_client_ips, " ", "")))

  name                = "client-${replace(each.value, ".", "-")}"
  resource_group_name = data.azurerm_resource_group.main.name
  server_name         = azurerm_mysql_flexible_server.main.name
  start_ip_address    = each.value
  end_ip_address      = each.value
}
