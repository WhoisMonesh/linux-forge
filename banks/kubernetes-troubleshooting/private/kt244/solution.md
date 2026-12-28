```bash
sed -i 's|wrong-label|log|g' /opt/k8s-fix/svc-log.yaml
cat /opt/k8s-fix/svc-log.yaml
```

**Why:** Replacing `wrong-label` with `log` restores valid configuration (`app: log`) without duplicating keys or corrupting the file.
