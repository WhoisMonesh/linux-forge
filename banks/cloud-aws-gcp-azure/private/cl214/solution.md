```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/helix.bicep
resource stg_helix 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stghelixlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
