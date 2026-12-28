```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/core.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:core@prod-proj.iam.gserviceaccount.com
EOF
```
