```bash
sed -i 's|wrong-label|bus|g' /opt/k8s-fix/svc-bus.yaml
cat /opt/k8s-fix/svc-bus.yaml
```

**Why:** Replacing `wrong-label` with `bus` restores valid configuration (`app: bus`) without duplicating keys or corrupting the file.
