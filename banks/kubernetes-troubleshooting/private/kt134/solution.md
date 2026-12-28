```bash
grep -n '16Mi' /opt/k8s-fix/oom-batch.yaml
sed -i 's|16Mi|512Mi|g' /opt/k8s-fix/oom-batch.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `16Mi` with `512Mi` restores valid configuration (`memory: "512Mi"`) without duplicating keys or corrupting the file.
