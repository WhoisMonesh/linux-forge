```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/acct.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: acct-db
spec:
  storageGB: 50
EOF
```
