```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/cloud.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:cloud@prod-proj.iam.gserviceaccount.com
EOF
```
