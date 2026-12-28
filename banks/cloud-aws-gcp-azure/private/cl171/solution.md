```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/nexus.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:nexus@prod-proj.iam.gserviceaccount.com
EOF
```
