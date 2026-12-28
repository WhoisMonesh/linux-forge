```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-blob.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: blob
spec:
  hosts: [blob.svc.cluster.local]
EOF
```
