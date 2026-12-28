```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-inv.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: inv-strict
spec:
  mtls:
    mode: STRICT
EOF
```
