```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-fed.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: fed-strict
spec:
  mtls:
    mode: STRICT
EOF
```
