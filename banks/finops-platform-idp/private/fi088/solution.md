```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cron.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: cron-db
spec:
  storageGB: 50
EOF
```
