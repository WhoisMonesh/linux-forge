```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/alpha.bicep
resource stg_alpha 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgalphalf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
