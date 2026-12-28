```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-alert.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: alert
spec:
  hosts: [alert.svc.cluster.local]
EOF
```
