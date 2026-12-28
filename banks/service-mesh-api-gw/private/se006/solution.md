```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-arch.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: arch
spec:
  hosts: [arch.svc.cluster.local]
EOF
```
