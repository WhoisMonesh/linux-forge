```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/lunar.bicep
resource stg_lunar 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stglunarlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
