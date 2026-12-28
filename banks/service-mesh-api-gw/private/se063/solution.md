```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-acct.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: acct-strict
spec:
  mtls:
    mode: STRICT
EOF
```
