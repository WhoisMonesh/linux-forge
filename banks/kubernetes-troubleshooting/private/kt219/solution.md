```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-evt.yaml
sed -i 's|wrong-label|evt|g' /opt/k8s-fix/svc-evt.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `evt` restores valid configuration (`app: evt`) without duplicating keys or corrupting the file.
