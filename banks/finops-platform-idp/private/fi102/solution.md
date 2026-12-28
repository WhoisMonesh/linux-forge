```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/form.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: form-db
spec:
  storageGB: 50
EOF
```
