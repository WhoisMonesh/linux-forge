```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-meta.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: meta
spec:
  hosts: [meta.svc.cluster.local]
EOF
```
