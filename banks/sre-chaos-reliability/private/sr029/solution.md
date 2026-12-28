```bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/dns.yaml
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  name: kill-dns
spec:
  action: pod-kill
  mode: one
EOF
```
