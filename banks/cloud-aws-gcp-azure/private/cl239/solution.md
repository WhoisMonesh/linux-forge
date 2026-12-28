```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/oxide.bicep
resource stg_oxide 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgoxidelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
