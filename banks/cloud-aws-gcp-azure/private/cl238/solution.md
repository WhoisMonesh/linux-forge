```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/origin.bicep
resource stg_origin 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgoriginlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
