```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/cloud.bicep
resource stg_cloud 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgcloudlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
