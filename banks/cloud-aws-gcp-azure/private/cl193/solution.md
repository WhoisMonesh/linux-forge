```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/carbon.bicep
resource stg_carbon 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgcarbonlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
