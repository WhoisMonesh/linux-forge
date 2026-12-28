```bash
sed -i 's|wrong-label|cli|g' /opt/k8s-fix/svc-cli.yaml
cat /opt/k8s-fix/svc-cli.yaml
```

**Why:** Replacing `wrong-label` with `cli` restores valid configuration (`app: cli`) without duplicating keys or corrupting the file.
