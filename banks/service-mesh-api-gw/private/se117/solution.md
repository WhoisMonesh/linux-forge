```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-job.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: job-strict
spec:
  mtls:
    mode: STRICT
EOF
```
