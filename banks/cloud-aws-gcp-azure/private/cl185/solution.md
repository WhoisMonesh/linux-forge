```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/epsilon.bicep
resource stg_epsilon 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgepsilonlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
