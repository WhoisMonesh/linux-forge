```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/lattice.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:lattice@prod-proj.iam.gserviceaccount.com
EOF
```
