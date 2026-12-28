```bash
sed -i 's|wrong-label|db|g' /opt/k8s-fix/svc-db.yaml
cat /opt/k8s-fix/svc-db.yaml
```

**Why:** Replacing `wrong-label` with `db` restores valid configuration (`app: db`) without duplicating keys or corrupting the file.
