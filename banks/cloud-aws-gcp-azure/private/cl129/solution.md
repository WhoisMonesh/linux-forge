```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/apex.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:apex@prod-proj.iam.gserviceaccount.com
EOF
```
