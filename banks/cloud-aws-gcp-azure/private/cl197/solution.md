```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/cobalt.bicep
resource stg_cobalt 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgcobaltlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
