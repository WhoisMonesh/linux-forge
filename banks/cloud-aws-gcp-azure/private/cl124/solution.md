```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/delta.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:delta@prod-proj.iam.gserviceaccount.com
EOF
```
