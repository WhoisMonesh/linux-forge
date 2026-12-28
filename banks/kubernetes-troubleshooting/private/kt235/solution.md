```bash
sed -i 's|wrong-label|hr|g' /opt/k8s-fix/svc-hr.yaml
cat /opt/k8s-fix/svc-hr.yaml
```

**Why:** Replacing `wrong-label` with `hr` restores valid configuration (`app: hr`) without duplicating keys or corrupting the file.
