```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/echo.bicep
resource stg_echo 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgecholf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
