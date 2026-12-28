```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/gamma.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:gamma@prod-proj.iam.gserviceaccount.com
EOF
```
