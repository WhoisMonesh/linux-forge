```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/lantern.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:lantern@prod-proj.iam.gserviceaccount.com
EOF
```
