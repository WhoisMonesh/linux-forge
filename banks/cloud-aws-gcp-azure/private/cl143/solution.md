```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/edge.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:edge@prod-proj.iam.gserviceaccount.com
EOF
```
