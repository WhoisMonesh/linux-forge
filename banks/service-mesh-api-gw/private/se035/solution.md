```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-fed.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: fed
spec:
  hosts: [fed.svc.cluster.local]
EOF
```
