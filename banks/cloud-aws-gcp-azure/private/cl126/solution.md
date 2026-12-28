```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/zeta.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:zeta@prod-proj.iam.gserviceaccount.com
EOF
```
