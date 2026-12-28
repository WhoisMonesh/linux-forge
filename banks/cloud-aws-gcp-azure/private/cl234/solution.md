```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/nova.bicep
resource stg_nova 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgnovalf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
