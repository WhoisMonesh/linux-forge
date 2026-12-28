```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/nova.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:nova@prod-proj.iam.gserviceaccount.com
EOF
```
