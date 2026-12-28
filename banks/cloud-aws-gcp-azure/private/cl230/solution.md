```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/meteor.bicep
resource stg_meteor 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgmeteorlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
