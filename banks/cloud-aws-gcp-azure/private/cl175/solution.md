```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/oasis.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:oasis@prod-proj.iam.gserviceaccount.com
EOF
```
