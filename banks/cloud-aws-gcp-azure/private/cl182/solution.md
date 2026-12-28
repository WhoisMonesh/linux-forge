```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/beta.bicep
resource stg_beta 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgbetalf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
