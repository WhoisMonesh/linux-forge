```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-fin.yaml
sed -i 's|wrong-label|fin|g' /opt/k8s-fix/svc-fin.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `fin` restores valid configuration (`app: fin`) without duplicating keys or corrupting the file.
