```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/legacy.bicep
resource stg_legacy 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stglegacylf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
