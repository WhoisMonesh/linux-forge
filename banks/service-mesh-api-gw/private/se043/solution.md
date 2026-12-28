```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-git.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: git
spec:
  hosts: [git.svc.cluster.local]
EOF
```
