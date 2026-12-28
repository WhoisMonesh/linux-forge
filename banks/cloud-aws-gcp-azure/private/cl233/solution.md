```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/node.bicep
resource stg_node 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgnodelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
