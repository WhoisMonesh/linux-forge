```bash
sed -i 's|wrong-label|etl|g' /opt/k8s-fix/svc-etl.yaml
cat /opt/k8s-fix/svc-etl.yaml
```

**Why:** Replacing `wrong-label` with `etl` restores valid configuration (`app: etl`) without duplicating keys or corrupting the file.
