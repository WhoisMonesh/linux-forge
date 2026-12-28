```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/core.bicep
resource stg_core 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgcorelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
