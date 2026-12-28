```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/echo.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:echo@prod-proj.iam.gserviceaccount.com
EOF
```
