```bash
sed -i 's|wrong-label|exp|g' /opt/k8s-fix/svc-exp.yaml
cat /opt/k8s-fix/svc-exp.yaml
```

**Why:** Replacing `wrong-label` with `exp` restores valid configuration (`app: exp`) without duplicating keys or corrupting the file.
