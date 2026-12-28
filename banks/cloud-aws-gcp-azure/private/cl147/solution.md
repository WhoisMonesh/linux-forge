```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/flare.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:flare@prod-proj.iam.gserviceaccount.com
EOF
```
