output "web_app_name" {
  description = "Name of the Web App, used by the Deploy stage."
  value       = azurerm_linux_web_app.main.name
}

output "web_app_hostname" {
  description = "Azure's own address of the site, and the target of the domain's CNAME record."
  value       = azurerm_linux_web_app.main.default_hostname
}

output "domain_verification_id" {
  description = "Value of the domain's asuid TXT record."
  value       = nonsensitive(azurerm_linux_web_app.main.custom_domain_verification_id)
}

output "mysql_host" {
  description = "Address of the database server."
  value       = azurerm_mysql_flexible_server.main.fqdn
}
