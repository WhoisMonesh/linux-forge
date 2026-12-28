```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/fusion.bicep
resource stg_fusion 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgfusionlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
