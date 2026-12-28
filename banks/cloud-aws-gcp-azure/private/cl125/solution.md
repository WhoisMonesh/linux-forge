```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/epsilon.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:epsilon@prod-proj.iam.gserviceaccount.com
EOF
```
