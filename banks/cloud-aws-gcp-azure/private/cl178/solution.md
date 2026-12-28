```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/origin.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:origin@prod-proj.iam.gserviceaccount.com
EOF
```
