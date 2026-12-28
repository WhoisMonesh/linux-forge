```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/comet.bicep
resource stg_comet 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgcometlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
