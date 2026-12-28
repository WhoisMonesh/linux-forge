```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cli.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: cli-db
spec:
  storageGB: 50
EOF
```
