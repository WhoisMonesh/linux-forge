```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/iron.bicep
resource stg_iron 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgironlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
