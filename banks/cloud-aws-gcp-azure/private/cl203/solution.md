```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/edge.bicep
resource stg_edge 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgedgelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
