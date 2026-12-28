```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/zeta.bicep
resource stg_zeta 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgzetalf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
