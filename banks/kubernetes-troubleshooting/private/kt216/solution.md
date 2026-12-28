```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-docs.yaml
sed -i 's|wrong-label|docs|g' /opt/k8s-fix/svc-docs.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `docs` restores valid configuration (`app: docs`) without duplicating keys or corrupting the file.
