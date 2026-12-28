```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/exp.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: exp-db
spec:
  storageGB: 50
EOF
```
