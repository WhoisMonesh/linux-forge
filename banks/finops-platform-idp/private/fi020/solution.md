```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/chat.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: chat
spec:
  type: service
  owner: team-chat
EOF
```
