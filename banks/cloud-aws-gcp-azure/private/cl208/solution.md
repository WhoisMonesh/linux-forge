```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/forge.bicep
resource stg_forge 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgforgelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
