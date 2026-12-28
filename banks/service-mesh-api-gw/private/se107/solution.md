```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-grpc.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: grpc-strict
spec:
  mtls:
    mode: STRICT
EOF
```
