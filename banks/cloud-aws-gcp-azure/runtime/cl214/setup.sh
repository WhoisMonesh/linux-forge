#!/usr/bin/env bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/helix.bicep
// Azure Bicep infrastructure template (azure-arm-bicep-storage-spec / cl214)
targetScope = 'resourceGroup'

@description('Azure region for deployment')
param location string = resourceGroup().location

@description('Deployment environment tag')
param environment string = 'prod'

resource stg_helix 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'LEGACY_DRIFT_CL214'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
