```bash
sed -i 's|wrong-label|batch|g' /opt/k8s-fix/svc-batch.yaml
cat /opt/k8s-fix/svc-batch.yaml
```

**Why:** Replacing `wrong-label` with `batch` restores valid configuration (`app: batch`) without duplicating keys or corrupting the file.
