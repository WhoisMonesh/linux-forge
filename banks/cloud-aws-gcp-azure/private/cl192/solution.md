```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/bridge.bicep
resource stg_bridge 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgbridgelf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
