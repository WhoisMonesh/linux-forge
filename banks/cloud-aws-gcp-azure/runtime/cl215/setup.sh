#!/usr/bin/env bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/horizon.bicep
// Azure Bicep infrastructure template (azure-arm-bicep-storage-spec / cl215)
targetScope = 'resourceGroup'

@description('Azure region for deployment')
param location string = resourceGroup().location

@description('Deployment environment tag')
param environment string = 'prod'

resource stg_horizon 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'LEGACY_DRIFT_CL215'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
