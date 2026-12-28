```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/jade.bicep
resource stg_jade 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgjadelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
