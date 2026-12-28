```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-etl.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: etl-strict
spec:
  mtls:
    mode: STRICT
EOF
```
