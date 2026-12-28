```bash
mkdir -p /opt/cloud/gcp/iam
cat <<'EOF' > /opt/cloud/gcp/iam/fiber.yaml
bindings:
  - role: roles/storage.objectViewer
    members:
      - serviceAccount:fiber@prod-proj.iam.gserviceaccount.com
EOF
```
