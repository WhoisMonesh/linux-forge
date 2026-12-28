```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/ember.bicep
resource stg_ember 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgemberlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
