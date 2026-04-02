##############################################################################
# Root Configuration — references the policy module
##############################################################################

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.80"
    }
  }

  backend "azurerm" {}
}

provider "azurerm" {
  features {}

  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id
  client_id       = var.client_id
  client_secret   = var.client_secret
}

data "azurerm_subscription" "current" {}

# ---------------------------------------------------------------------------
# Module call — pin to a Git tag for version control
# ---------------------------------------------------------------------------
module "policy_diag_sql" {
  source = "git::https://github.com/<ORG>/terraform-azure-policy-module.git?ref=v1.0.0"

  subscription_id     = data.azurerm_subscription.current.id
  resource_type       = "Microsoft.Sql/servers/databases"
  policy_name         = "require-diag-sql-db"
  policy_display_name = "Require Diagnostic Settings on SQL Databases"
  policy_effect       = "AuditIfNotExists"
}

# You can call the same module multiple times for different resource types:

# module "policy_diag_keyvault" {
#   source = "git::https://github.com/<ORG>/terraform-azure-policy-module.git?ref=v1.0.0"
#
#   subscription_id     = data.azurerm_subscription.current.id
#   resource_type       = "Microsoft.KeyVault/vaults"
#   policy_name         = "require-diag-keyvault"
#   policy_display_name = "Require Diagnostic Settings on Key Vaults"
#   policy_effect       = "AuditIfNotExists"
# }
