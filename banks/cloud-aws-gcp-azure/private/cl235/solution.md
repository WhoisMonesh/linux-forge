```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/oasis.bicep
resource stg_oasis 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgoasislf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
