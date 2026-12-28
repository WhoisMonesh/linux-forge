```bash
sed -i 's|wrong-label|cache|g' /opt/k8s-fix/svc-cache.yaml
cat /opt/k8s-fix/svc-cache.yaml
```

**Why:** Replacing `wrong-label` with `cache` restores valid configuration (`app: cache`) without duplicating keys or corrupting the file.
