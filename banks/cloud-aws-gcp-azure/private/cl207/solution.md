```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/flare.bicep
resource stg_flare 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgflarelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
