```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/crm.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: crm-db
spec:
  storageGB: 50
EOF
```
