```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-mesh.yaml
sed -i 's|wrong-label|mesh|g' /opt/k8s-fix/svc-mesh.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `mesh` restores valid configuration (`app: mesh`) without duplicating keys or corrupting the file.
