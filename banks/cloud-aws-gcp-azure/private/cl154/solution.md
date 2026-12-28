```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/helix.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:helix@prod-proj.iam.gserviceaccount.com
EOF
```
