```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cli.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: cli-strict
spec:
  mtls:
    mode: STRICT
EOF
```
