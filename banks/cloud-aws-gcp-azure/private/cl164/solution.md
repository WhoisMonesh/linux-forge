```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/lens.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:lens@prod-proj.iam.gserviceaccount.com
EOF
```
