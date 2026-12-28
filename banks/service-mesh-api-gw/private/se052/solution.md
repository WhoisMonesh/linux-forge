```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-img.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: img
spec:
  hosts: [img.svc.cluster.local]
EOF
```
