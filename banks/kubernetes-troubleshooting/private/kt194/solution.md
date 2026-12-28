```bash
sed -i 's|wrong-label|auto|g' /opt/k8s-fix/svc-auto.yaml
cat /opt/k8s-fix/svc-auto.yaml
```

**Why:** Replacing `wrong-label` with `auto` restores valid configuration (`app: auto`) without duplicating keys or corrupting the file.
