```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/peak.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:peak@prod-proj.iam.gserviceaccount.com
EOF
```
