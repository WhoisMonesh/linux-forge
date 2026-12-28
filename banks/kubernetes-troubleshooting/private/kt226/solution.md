```bash
sed -i 's|wrong-label|form|g' /opt/k8s-fix/svc-form.yaml
cat /opt/k8s-fix/svc-form.yaml
```

**Why:** Replacing `wrong-label` with `form` restores valid configuration (`app: form`) without duplicating keys or corrupting the file.
