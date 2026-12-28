```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-log.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: log-strict
spec:
  mtls:
    mode: STRICT
EOF
```
