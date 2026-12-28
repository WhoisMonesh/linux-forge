```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/horizon.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:horizon@prod-proj.iam.gserviceaccount.com
EOF
```
