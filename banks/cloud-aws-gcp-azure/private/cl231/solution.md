```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/nexus.bicep
resource stg_nexus 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgnexuslf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
