```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-auto.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: auto
spec:
  hosts: [auto.svc.cluster.local]
EOF
```
