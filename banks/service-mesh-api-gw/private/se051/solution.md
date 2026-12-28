```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-idx.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: idx
spec:
  hosts: [idx.svc.cluster.local]
EOF
```
