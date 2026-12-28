```bash
sed -i 's|wrong-label|ing|g' /opt/k8s-fix/svc-ing.yaml
cat /opt/k8s-fix/svc-ing.yaml
```

**Why:** Replacing `wrong-label` with `ing` restores valid configuration (`app: ing`) without duplicating keys or corrupting the file.
