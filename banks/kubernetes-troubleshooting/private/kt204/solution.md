```bash
sed -i 's|wrong-label|cdn|g' /opt/k8s-fix/svc-cdn.yaml
cat /opt/k8s-fix/svc-cdn.yaml
```

**Why:** Replacing `wrong-label` with `cdn` restores valid configuration (`app: cdn`) without duplicating keys or corrupting the file.
