```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cache.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cache
spec:
  hosts: [cache.svc.cluster.local]
EOF
```
