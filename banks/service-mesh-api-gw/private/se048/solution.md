```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-hook.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: hook
spec:
  hosts: [hook.svc.cluster.local]
EOF
```
