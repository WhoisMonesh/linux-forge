```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-log.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: log
spec:
  hosts: [log.svc.cluster.local]
EOF
```
