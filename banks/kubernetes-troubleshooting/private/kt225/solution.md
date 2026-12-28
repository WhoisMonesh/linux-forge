```bash
sed -i 's|wrong-label|flow|g' /opt/k8s-fix/svc-flow.yaml
cat /opt/k8s-fix/svc-flow.yaml
```

**Why:** Replacing `wrong-label` with `flow` restores valid configuration (`app: flow`) without duplicating keys or corrupting the file.
