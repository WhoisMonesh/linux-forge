```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/lantern.bicep
resource stg_lantern 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stglanternlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
