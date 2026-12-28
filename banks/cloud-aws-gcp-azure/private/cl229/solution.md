```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/mesh.bicep
resource stg_mesh 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgmeshlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
