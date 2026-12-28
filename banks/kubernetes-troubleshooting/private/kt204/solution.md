```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-cdn.yaml
sed -i 's|wrong-label|cdn|g' /opt/k8s-fix/svc-cdn.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `cdn` restores valid configuration (`app: cdn`) without duplicating keys or corrupting the file.
