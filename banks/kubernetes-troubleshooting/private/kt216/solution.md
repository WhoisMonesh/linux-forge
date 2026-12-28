```bash
sed -i 's|wrong-label|docs|g' /opt/k8s-fix/svc-docs.yaml
cat /opt/k8s-fix/svc-docs.yaml
```

**Why:** Replacing `wrong-label` with `docs` restores valid configuration (`app: docs`) without duplicating keys or corrupting the file.
