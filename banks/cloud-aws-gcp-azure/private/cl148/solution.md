```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/forge.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:forge@prod-proj.iam.gserviceaccount.com
EOF
```
