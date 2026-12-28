```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/glide.bicep
resource stg_glide 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgglidelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
