```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-key.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: key
spec:
  hosts: [key.svc.cluster.local]
EOF
```
