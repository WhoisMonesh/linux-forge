```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/crown.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:crown@prod-proj.iam.gserviceaccount.com
EOF
```
