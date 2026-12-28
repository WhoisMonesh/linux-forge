```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/mesh.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:mesh@prod-proj.iam.gserviceaccount.com
EOF
```
