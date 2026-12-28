```bash
sed -i 's|wrong-label|hook|g' /opt/k8s-fix/svc-hook.yaml
cat /opt/k8s-fix/svc-hook.yaml
```

**Why:** Replacing `wrong-label` with `hook` restores valid configuration (`app: hook`) without duplicating keys or corrupting the file.
