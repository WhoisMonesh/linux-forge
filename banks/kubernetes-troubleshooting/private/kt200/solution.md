```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-bus.yaml
sed -i 's|wrong-label|bus|g' /opt/k8s-fix/svc-bus.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `bus` restores valid configuration (`app: bus`) without duplicating keys or corrupting the file.
