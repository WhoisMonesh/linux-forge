```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/frost.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:frost@prod-proj.iam.gserviceaccount.com
EOF
```
