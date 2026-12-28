```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/gamma.bicep
resource stg_gamma 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stggammalf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
