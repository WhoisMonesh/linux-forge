```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/node.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:node@prod-proj.iam.gserviceaccount.com
EOF
```
