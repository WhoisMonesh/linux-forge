#!/usr/bin/env bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/epsilon.bicep
// Azure Bicep infrastructure template (azure-arm-bicep-storage-spec / cl185)
targetScope = 'resourceGroup'

@description('Azure region for deployment')
param location string = resourceGroup().location

@description('Deployment environment tag')
param environment string = 'prod'

resource stg_epsilon 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'temp-lifecycle-rule'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
