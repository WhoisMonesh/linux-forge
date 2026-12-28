```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/carbon.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:carbon@prod-proj.iam.gserviceaccount.com
EOF
```
