```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-file.yaml
sed -i 's|wrong-label|file|g' /opt/k8s-fix/svc-file.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `file` restores valid configuration (`app: file`) without duplicating keys or corrupting the file.
