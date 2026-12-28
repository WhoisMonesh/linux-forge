```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/fiber.bicep
resource stg_fiber 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgfiberlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
