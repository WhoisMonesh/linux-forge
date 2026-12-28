```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/matrix.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:matrix@prod-proj.iam.gserviceaccount.com
EOF
```
