```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/onyx.bicep
resource stg_onyx 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgonyxlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
