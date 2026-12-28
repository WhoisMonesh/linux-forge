```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/ci.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: ci-db
spec:
  storageGB: 50
EOF
```
