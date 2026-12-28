```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/cobalt.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:cobalt@prod-proj.iam.gserviceaccount.com
EOF
```
