```bash
sed -i 's|wrong-label|alert|g' /opt/k8s-fix/svc-alert.yaml
cat /opt/k8s-fix/svc-alert.yaml
```

**Why:** Replacing `wrong-label` with `alert` restores valid configuration (`app: alert`) without duplicating keys or corrupting the file.
