```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/mercury.bicep
resource stg_mercury 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgmercurylf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
