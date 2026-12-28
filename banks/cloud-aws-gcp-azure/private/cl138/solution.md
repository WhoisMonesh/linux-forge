```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/comet.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:comet@prod-proj.iam.gserviceaccount.com
EOF
```
