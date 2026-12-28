```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/atlas.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:atlas@prod-proj.iam.gserviceaccount.com
EOF
```
