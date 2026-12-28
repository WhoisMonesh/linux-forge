```bash
sed -i 's|wrong-label|evt|g' /opt/k8s-fix/svc-evt.yaml
cat /opt/k8s-fix/svc-evt.yaml
```

**Why:** Replacing `wrong-label` with `evt` restores valid configuration (`app: evt`) without duplicating keys or corrupting the file.
