```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/orbit.bicep
resource stg_orbit 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgorbitlf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
