```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/horizon.bicep
resource stg_horizon 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stghorizonlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
