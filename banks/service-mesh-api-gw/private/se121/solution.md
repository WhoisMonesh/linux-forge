```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-mail.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: mail-strict
spec:
  mtls:
    mode: STRICT
EOF
```
