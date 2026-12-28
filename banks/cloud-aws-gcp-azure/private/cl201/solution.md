```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/drift.bicep
resource stg_drift 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgdriftlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
