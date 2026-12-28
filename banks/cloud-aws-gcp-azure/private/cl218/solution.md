```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/jet.bicep
resource stg_jet 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgjetlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
