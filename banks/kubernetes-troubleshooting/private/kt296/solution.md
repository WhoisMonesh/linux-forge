```bash
grep -n 'privileged: true' /opt/k8s-fix/sec-hook.yaml
sed -i 's|privileged: true|privileged: false|g' /opt/k8s-fix/sec-hook.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `privileged: true` with `privileged: false` restores valid configuration (`privileged: false`) without duplicating keys or corrupting the file.
