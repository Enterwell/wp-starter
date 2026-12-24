# Settings of the production environment, explained in variables.tf. Don't put passwords here.

# Change the region and sizes to what your subscription allows, see "Choose the region and size" in the README
location = "austriaeast"

app_service_sku = "B1"
mysql_sku       = "B_Standard_B1ms"

# See "Add a domain" in the README
custom_domain             = ""
custom_domain_certificate = false
