```bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/auto.yaml
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  name: kill-auto
spec:
  action: pod-kill
  mode: one
EOF
```
