```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/kernel.bicep
resource stg_kernel 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgkernellf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
