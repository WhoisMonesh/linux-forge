```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/falcon.bicep
resource stg_falcon 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgfalconlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
