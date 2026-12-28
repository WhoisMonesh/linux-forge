```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/cedar.bicep
resource stg_cedar 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgcedarlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
