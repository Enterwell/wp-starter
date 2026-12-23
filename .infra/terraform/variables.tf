# --- Set by pipeline.sh ---

variable "subscription_id" {
  description = "Azure subscription that holds the resource group."
  type        = string
}

variable "resource_group_name" {
  description = "Existing resource group in which everything is created."
  type        = string
}

variable "container_registry_name" {
  description = "Existing container registry with the site's image, in the same subscription."
  type        = string
}

variable "container_registry_resource_group" {
  description = "Resource group of the container registry."
  type        = string
}

variable "project_name" {
  description = "Start of every resource name and the name of the image. Must be unique in all of Azure."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,38}[a-z0-9]$", var.project_name))
    error_message = "Use 3-40 lowercase letters, digits and hyphens. Start with a letter and don't end with a hyphen."
  }
}

variable "environment" {
  description = "Which environment to create: production or staging."
  type        = string

  validation {
    condition     = contains(["production", "staging"], var.environment)
    error_message = "Use production or staging."
  }
}

variable "mysql_client_ips" {
  description = "Public IPv4 addresses that may connect to MySQL directly, separated by commas, or none."
  type        = string
  default     = "none"

  validation {
    condition     = var.mysql_client_ips == "none" || alltrue([for ip in split(",", replace(var.mysql_client_ips, " ", "")) : can(regex("^[0-9.]+$", ip)) && can(cidrhost("${ip}/32", 0))])
    error_message = "Use IPv4 addresses separated by commas, or none."
  }
}

# --- Set in production.tfvars and staging.tfvars ---

variable "location" {
  description = "Azure region. Changing it later means creating everything again."
  type        = string
}

variable "app_service_sku" {
  description = "Size of the server: B1 = 1 core and 1.75 GB RAM, B2 = 2 cores and 3.5 GB RAM."
  type        = string
  default     = "B1"
}

variable "mysql_sku" {
  description = "Size of the database server."
  type        = string
  default     = "B_Standard_B1ms"
}

variable "custom_domain" {
  description = "Domain of the site, for example www.example.com. Empty = only the azurewebsites.net address."
  type        = string
  default     = ""

  validation {
    condition     = var.custom_domain == "" || can(regex("^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$", var.custom_domain))
    error_message = "Use a lowercase domain without https:// and slashes, for example www.example.com."
  }
}

variable "custom_domain_certificate" {
  description = "Create the free HTTPS certificate. Needs the domain's DNS record to already point to the Web App."
  type        = bool
  default     = false

  validation {
    condition     = !var.custom_domain_certificate || var.custom_domain != ""
    error_message = "custom_domain_certificate needs custom_domain."
  }
}
