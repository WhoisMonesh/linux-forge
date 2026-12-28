```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/omega.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:omega@prod-proj.iam.gserviceaccount.com
EOF
```
