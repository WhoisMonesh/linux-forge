```bash
sed -i 's|wrong-label|app|g' /opt/k8s-fix/svc-app.yaml
cat /opt/k8s-fix/svc-app.yaml
```

**Why:** Replacing `wrong-label` with `app` restores valid configuration (`app: app`) without duplicating keys or corrupting the file.
