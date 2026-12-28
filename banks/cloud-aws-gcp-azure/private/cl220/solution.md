```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/kite.bicep
resource stg_kite 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgkitelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
