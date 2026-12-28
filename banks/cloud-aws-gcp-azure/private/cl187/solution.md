```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/theta.bicep
resource stg_theta 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgthetalf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
