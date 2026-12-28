```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/jet.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:jet@prod-proj.iam.gserviceaccount.com
EOF
```
