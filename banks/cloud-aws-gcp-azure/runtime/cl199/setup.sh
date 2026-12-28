#!/usr/bin/env bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/core.bicep
// Azure Bicep infrastructure template (azure-arm-bicep-storage-spec / cl199)
targetScope = 'resourceGroup'

@description('Azure region for deployment')
param location string = resourceGroup().location

@description('Deployment environment tag')
param environment string = 'prod'

resource stg_core 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'LEGACY_DRIFT_CL199'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
