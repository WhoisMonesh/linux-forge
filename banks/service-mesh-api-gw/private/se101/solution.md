```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-flow.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: flow-strict
spec:
  mtls:
    mode: STRICT
EOF
```
