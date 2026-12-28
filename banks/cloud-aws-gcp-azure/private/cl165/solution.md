```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/lunar.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:lunar@prod-proj.iam.gserviceaccount.com
EOF
```
