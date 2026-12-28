```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/git.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: git-db
spec:
  storageGB: 50
EOF
```
