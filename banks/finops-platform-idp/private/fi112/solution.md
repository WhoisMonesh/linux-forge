```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/iam.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: iam-db
spec:
  storageGB: 50
EOF
```
