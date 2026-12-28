```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/gql.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: gql-db
spec:
  storageGB: 50
EOF
```
