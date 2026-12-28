```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/lens.bicep
resource stg_lens 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stglenslf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
