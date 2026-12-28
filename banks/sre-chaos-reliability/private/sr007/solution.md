```bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/auth.yaml
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  name: kill-auth
spec:
  action: pod-kill
  mode: one
EOF
```
