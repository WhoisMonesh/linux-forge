```bash
grep -n 'broken_cmd' /opt/k8s-fix/crash-etl.yaml
sed -i 's|broken_cmd|sh|g' /opt/k8s-fix/crash-etl.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `broken_cmd` with `sh` restores valid configuration (`command: ["/bin/sh"]`) without duplicating keys or corrupting the file.
