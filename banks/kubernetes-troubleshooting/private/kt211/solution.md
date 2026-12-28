```bash
sed -i 's|wrong-label|crm|g' /opt/k8s-fix/svc-crm.yaml
cat /opt/k8s-fix/svc-crm.yaml
```

**Why:** Replacing `wrong-label` with `crm` restores valid configuration (`app: crm`) without duplicating keys or corrupting the file.
