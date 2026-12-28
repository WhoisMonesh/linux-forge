```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/meadow.bicep
resource stg_meadow 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgmeadowlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
