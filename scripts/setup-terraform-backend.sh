#!/bin/bash
set -e

# Check for Azure CLI login status
echo "Checking Azure CLI login status..."
az account show &> /dev/null || {
  echo "You need to login to Azure CLI first"
  echo "Run 'az login' and follow the instructions"
  exit 1
}

# Variables
RESOURCE_GROUP_NAME="<REPLACE>"
STORAGE_ACCOUNT_NAME="<REPLACE>"
CONTAINER_NAMES="tfstate tfkeyvault tfstateservers"
LOCATION="uksouth"

# Create resource group if it doesn't exist
echo "Creating resource group $RESOURCE_GROUP_NAME in $LOCATION (if it doesn't exist)..."
az group create --name "$RESOURCE_GROUP_NAME" --location "$LOCATION" --only-show-errors

# Create storage account
echo "Creating storage account $STORAGE_ACCOUNT_NAME..."
az storage account create --resource-group "$RESOURCE_GROUP_NAME" \
  --name "$STORAGE_ACCOUNT_NAME" \
  --sku Standard_LRS \
  --encryption-services blob \
  --location "$LOCATION" \
  --only-show-errors

# Get storage account key
echo "Getting storage account key..."
ACCOUNT_KEY=$(az storage account keys list --resource-group "$RESOURCE_GROUP_NAME" \
  --account-name "$STORAGE_ACCOUNT_NAME" --query '[0].value' -o tsv)

# Create blob container
echo "Creating blob containers.."
for container in ${CONTAINER_NAMES};
do
az storage container create --name "$container" \
  --account-name "$STORAGE_ACCOUNT_NAME" \
  --account-key "$ACCOUNT_KEY" \
  --only-show-errors
done

echo "Terraform backend storage account created successfully!"
echo ""
echo "Use the following configuration in your backend.tf file:"
echo "=================================================================="
echo "terraform {"
echo "  backend \"azurerm\" {"
echo "    resource_group_name   = \"$RESOURCE_GROUP_NAME\""
echo "    storage_account_name  = \"$STORAGE_ACCOUNT_NAME\""
echo "    container_name        = \"$CONTAINER_NAMES\"  (one of)"
echo "    key                   = \"terraform.tfstate\""
echo "  }"
echo "}"
echo "=================================================================="
echo ""
echo "Be sure to set the ARM_ACCESS_KEY environment variable:"
echo "export ARM_ACCESS_KEY=\"$ACCOUNT_KEY\""
