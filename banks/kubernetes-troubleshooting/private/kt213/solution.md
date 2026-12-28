```bash
sed -i 's|wrong-label|data|g' /opt/k8s-fix/svc-data.yaml
cat /opt/k8s-fix/svc-data.yaml
```

**Why:** Replacing `wrong-label` with `data` restores valid configuration (`app: data`) without duplicating keys or corrupting the file.
