```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/crown.bicep
resource stg_crown 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgcrownlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
