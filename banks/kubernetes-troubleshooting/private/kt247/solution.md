```bash
sed -i 's|wrong-label|mesh|g' /opt/k8s-fix/svc-mesh.yaml
cat /opt/k8s-fix/svc-mesh.yaml
```

**Why:** Replacing `wrong-label` with `mesh` restores valid configuration (`app: mesh`) without duplicating keys or corrupting the file.
