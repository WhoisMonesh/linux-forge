```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/cipher.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:cipher@prod-proj.iam.gserviceaccount.com
EOF
```
