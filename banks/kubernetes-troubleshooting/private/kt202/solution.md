```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-calc.yaml
sed -i 's|wrong-label|calc|g' /opt/k8s-fix/svc-calc.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `calc` restores valid configuration (`app: calc`) without duplicating keys or corrupting the file.
