```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/kernel.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:kernel@prod-proj.iam.gserviceaccount.com
EOF
```
