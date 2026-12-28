```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/bill.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: bill-db
spec:
  storageGB: 50
EOF
```
