```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/meteor.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:meteor@prod-proj.iam.gserviceaccount.com
EOF
```
