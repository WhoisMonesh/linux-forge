```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/granite.bicep
resource stg_granite 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stggranitelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
