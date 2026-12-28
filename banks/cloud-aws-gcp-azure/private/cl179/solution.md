```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/oxide.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:oxide@prod-proj.iam.gserviceaccount.com
EOF
```
