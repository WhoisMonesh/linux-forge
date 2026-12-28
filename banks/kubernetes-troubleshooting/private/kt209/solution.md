```bash
sed -i 's|wrong-label|cms|g' /opt/k8s-fix/svc-cms.yaml
cat /opt/k8s-fix/svc-cms.yaml
```

**Why:** Replacing `wrong-label` with `cms` restores valid configuration (`app: cms`) without duplicating keys or corrupting the file.
