```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/fusion.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:fusion@prod-proj.iam.gserviceaccount.com
EOF
```
