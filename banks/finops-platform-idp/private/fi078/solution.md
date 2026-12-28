```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/calc.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: calc-db
spec:
  storageGB: 50
EOF
```
