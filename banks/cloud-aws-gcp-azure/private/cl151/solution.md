```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/glide.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:glide@prod-proj.iam.gserviceaccount.com
EOF
```
