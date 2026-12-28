```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-core.yaml
sed -i 's|wrong-label|core|g' /opt/k8s-fix/svc-core.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `core` restores valid configuration (`app: core`) without duplicating keys or corrupting the file.
