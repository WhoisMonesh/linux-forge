```bash
sed -i 's|wrong-label|file|g' /opt/k8s-fix/svc-file.yaml
cat /opt/k8s-fix/svc-file.yaml
```

**Why:** Replacing `wrong-label` with `file` restores valid configuration (`app: file`) without duplicating keys or corrupting the file.
