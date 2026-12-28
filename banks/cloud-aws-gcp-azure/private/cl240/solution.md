```bash
mkdir -p /opt/cloud/azure
cat <<'EOF' > /opt/cloud/azure/peak.bicep
resource stg_peak 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'stgpeaklf'
  location: 'centralindia'
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}
EOF
```
