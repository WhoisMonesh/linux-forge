```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/meadow.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:meadow@prod-proj.iam.gserviceaccount.com
EOF
```
