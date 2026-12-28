```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/cedar.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:cedar@prod-proj.iam.gserviceaccount.com
EOF
```
