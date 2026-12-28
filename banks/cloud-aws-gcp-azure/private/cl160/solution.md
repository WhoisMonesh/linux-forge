```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/kite.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:kite@prod-proj.iam.gserviceaccount.com
EOF
```
