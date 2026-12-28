```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/atlas.bicep
resource stg_atlas 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgatlaslf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
