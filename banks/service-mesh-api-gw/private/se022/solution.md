```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cli.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cli
spec:
  hosts: [cli.svc.cluster.local]
EOF
```
