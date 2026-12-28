```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/drift.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:drift@prod-proj.iam.gserviceaccount.com
EOF
```
