```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-chat.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: chat-strict
spec:
  mtls:
    mode: STRICT
EOF
```
