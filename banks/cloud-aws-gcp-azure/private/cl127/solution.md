```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/theta.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:theta@prod-proj.iam.gserviceaccount.com
EOF
```
