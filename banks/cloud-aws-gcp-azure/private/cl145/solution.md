```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/falcon.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:falcon@prod-proj.iam.gserviceaccount.com
EOF
```
