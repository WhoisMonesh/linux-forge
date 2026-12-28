```bash
sed -i 's|wrong-label|cron|g' /opt/k8s-fix/svc-cron.yaml
cat /opt/k8s-fix/svc-cron.yaml
```

**Why:** Replacing `wrong-label` with `cron` restores valid configuration (`app: cron`) without duplicating keys or corrupting the file.
