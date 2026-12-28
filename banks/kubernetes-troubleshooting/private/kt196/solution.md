```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-batch.yaml
sed -i 's|wrong-label|batch|g' /opt/k8s-fix/svc-batch.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `batch` restores valid configuration (`app: batch`) without duplicating keys or corrupting the file.
