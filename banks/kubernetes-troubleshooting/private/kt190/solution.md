```bash
sed -i 's|wrong-label|api|g' /opt/k8s-fix/svc-api.yaml
cat /opt/k8s-fix/svc-api.yaml
```

**Why:** Replacing `wrong-label` with `api` restores valid configuration (`app: api`) without duplicating keys or corrupting the file.
