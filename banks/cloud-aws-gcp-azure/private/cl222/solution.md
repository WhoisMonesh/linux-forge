```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/lattice.bicep
resource stg_lattice 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stglatticelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
