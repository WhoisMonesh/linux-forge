```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/mercury.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:mercury@prod-proj.iam.gserviceaccount.com
EOF
```
