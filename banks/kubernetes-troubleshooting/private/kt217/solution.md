```bash
sed -i 's|wrong-label|edge|g' /opt/k8s-fix/svc-edge.yaml
cat /opt/k8s-fix/svc-edge.yaml
```

**Why:** Replacing `wrong-label` with `edge` restores valid configuration (`app: edge`) without duplicating keys or corrupting the file.
