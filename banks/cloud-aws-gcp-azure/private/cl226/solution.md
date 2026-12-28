```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/matrix.bicep
resource stg_matrix 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgmatrixlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
