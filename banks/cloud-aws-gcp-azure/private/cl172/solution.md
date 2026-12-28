```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/nimbus.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:nimbus@prod-proj.iam.gserviceaccount.com
EOF
```
