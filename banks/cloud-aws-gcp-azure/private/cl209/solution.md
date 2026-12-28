```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/frost.bicep
resource stg_frost 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgfrostlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
