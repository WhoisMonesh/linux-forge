```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cms.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: cms-db
spec:
  storageGB: 50
EOF
```
