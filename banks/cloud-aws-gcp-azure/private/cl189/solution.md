```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/apex.bicep
resource stg_apex 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgapexlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
