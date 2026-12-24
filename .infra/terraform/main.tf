locals {
  # <project_name> for production, <project_name>-staging for staging
  name = var.environment == "production" ? var.project_name : "${var.project_name}-${var.environment}"

  tags = {
    project     = var.project_name
    environment = var.environment
    managed-by  = "terraform"
  }
}

# Created by an Azure admin, because the pipeline has rights only inside it
data "azurerm_resource_group" "main" {
  name = var.resource_group_name
}
