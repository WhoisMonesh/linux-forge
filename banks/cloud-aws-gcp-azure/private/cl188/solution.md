```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/omega.bicep
resource stg_omega 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgomegalf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
