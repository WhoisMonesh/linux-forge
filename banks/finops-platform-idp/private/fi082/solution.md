```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/chat.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: chat-db
spec:
  storageGB: 50
EOF
```
