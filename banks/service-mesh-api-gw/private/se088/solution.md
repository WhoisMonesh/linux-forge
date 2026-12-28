```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cron.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: cron-strict
spec:
  mtls:
    mode: STRICT
EOF
```
