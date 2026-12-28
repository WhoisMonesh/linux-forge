```bash
sed -i 's|wrong-label|calc|g' /opt/k8s-fix/svc-calc.yaml
cat /opt/k8s-fix/svc-calc.yaml
```

**Why:** Replacing `wrong-label` with `calc` restores valid configuration (`app: calc`) without duplicating keys or corrupting the file.
