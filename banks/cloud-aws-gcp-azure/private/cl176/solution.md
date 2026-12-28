```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/onyx.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:onyx@prod-proj.iam.gserviceaccount.com
EOF
```
