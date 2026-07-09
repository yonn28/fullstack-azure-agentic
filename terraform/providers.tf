# -----------------------------------------------------------------------------
# Provider configuration
#
# Credentials come from variables (never hardcode secrets). Provide them via:
#   - secrets.auto.tfvars (gitignored, loaded automatically), or
#   - TF_VAR_client_id / TF_VAR_client_secret / TF_VAR_tenant_id /
#     TF_VAR_subscription_id environment variables.
#
# In the CD pipeline these come from repository/environment secrets.
# -----------------------------------------------------------------------------

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.117"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  # Remote state per environment. Create the backend storage account first,
  # or pass -backend-config in the CD pipeline:
  #
  # backend "azurerm" {
  #   resource_group_name  = "rg-tfstate"
  #   storage_account_name = "strdicidrtfstate"
  #   container_name       = "tfstate"
  #   key                  = "rdicidr.<environment>.tfstate"
  # }
}

provider "azurerm" {
  features {}

  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
  subscription_id = var.subscription_id
}
