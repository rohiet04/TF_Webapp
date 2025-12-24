
terraform {
  required_providers {
    azurerm = {
    source = "hashicorp/azurerm"
    version = "4.0.0"
    }
  }
}


terraform {
  backend "azurerm" {
    resource_group_name  = "SampleRGName"  # Can be passed via `-backend-config=`"resource_group_name=<resource group name>"` in the `init` command.
    storage_account_name = "SampleSTGName"                      # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "SampleCNName"                       # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "Sample.tfstate"        # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
}


provider "azurerm" {
  subscription_id = "Samplesubscription_id"
  tenant_id = "Sampletenant_id"
  features {}
}



