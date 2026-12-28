```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/harbor.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:harbor@prod-proj.iam.gserviceaccount.com
EOF
```
