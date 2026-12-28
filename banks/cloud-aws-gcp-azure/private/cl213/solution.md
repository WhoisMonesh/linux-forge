```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/harbor.bicep
resource stg_harbor 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgharborlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
