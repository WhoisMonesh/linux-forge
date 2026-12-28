```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/orbit.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:orbit@prod-proj.iam.gserviceaccount.com
EOF
```
