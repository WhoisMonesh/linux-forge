```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/granite.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:granite@prod-proj.iam.gserviceaccount.com
EOF
```
