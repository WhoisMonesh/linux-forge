```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-fin.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: fin
spec:
  hosts: [fin.svc.cluster.local]
EOF
```
