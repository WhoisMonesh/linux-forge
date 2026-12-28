```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/delta.bicep
resource stg_delta 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgdeltalf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
