```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-acct.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: acct
spec:
  hosts: [acct.svc.cluster.local]
EOF
```
