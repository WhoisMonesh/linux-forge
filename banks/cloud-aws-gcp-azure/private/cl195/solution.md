```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/cipher.bicep
resource stg_cipher 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgcipherlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
