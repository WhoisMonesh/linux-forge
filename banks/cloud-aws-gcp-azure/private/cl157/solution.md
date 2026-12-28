```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/jade.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:jade@prod-proj.iam.gserviceaccount.com
EOF
```
