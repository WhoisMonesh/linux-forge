```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-batch.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: batch-strict
spec:
  mtls:
    mode: STRICT
EOF
```
