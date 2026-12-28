```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/bridge.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:bridge@prod-proj.iam.gserviceaccount.com
EOF
```
