```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/fed.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: fed-db
spec:
  storageGB: 50
EOF
```
