```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/nimbus.bicep
resource stg_nimbus 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgnimbuslf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
