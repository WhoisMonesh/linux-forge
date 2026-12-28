```bash
grep -n 'broken_cmd' /opt/k8s-fix/crash-cdn.yaml
sed -i 's|broken_cmd|sh|g' /opt/k8s-fix/crash-cdn.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `broken_cmd` with `sh` restores valid configuration (`command: ["/bin/sh"]`) without duplicating keys or corrupting the file.
