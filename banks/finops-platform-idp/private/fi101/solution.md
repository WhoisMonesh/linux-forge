```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/flow.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: flow-db
spec:
  storageGB: 50
EOF
```
