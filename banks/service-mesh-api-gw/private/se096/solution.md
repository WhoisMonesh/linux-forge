```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-exp.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: exp-strict
spec:
  mtls:
    mode: STRICT
EOF
```
