```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/beacon.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:beacon@prod-proj.iam.gserviceaccount.com
EOF
```
