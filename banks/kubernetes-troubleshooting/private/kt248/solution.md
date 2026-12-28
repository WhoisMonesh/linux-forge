```bash
sed -i 's|wrong-label|meta|g' /opt/k8s-fix/svc-meta.yaml
cat /opt/k8s-fix/svc-meta.yaml
```

**Why:** Replacing `wrong-label` with `meta` restores valid configuration (`app: meta`) without duplicating keys or corrupting the file.
