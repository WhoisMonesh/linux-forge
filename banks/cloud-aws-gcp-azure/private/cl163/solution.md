```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/legacy.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:legacy@prod-proj.iam.gserviceaccount.com
EOF
```
