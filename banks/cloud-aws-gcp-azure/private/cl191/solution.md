```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/beacon.bicep
resource stg_beacon 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgbeaconlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
