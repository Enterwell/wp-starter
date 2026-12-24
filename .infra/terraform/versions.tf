terraform {
  # Older versions can't log in to the state storage with a pipeline's service connection
  required_version = ">= 1.11"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  # The state holds the generated database password, so it is kept in Azure Storage and never in git.
  # pipeline.sh passes its location from the pipeline variables.
  backend "azurerm" {
    use_azuread_auth = true
  }
}

# Uses the login of the Azure CLI. In the pipeline that is the service connection.
provider "azurerm" {
  features {}

  subscription_id = var.subscription_id

  # The service connection has rights only in the resource group, so an Azure admin registers these once
  resource_provider_registrations = "none"
}
