```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-flag.yaml
sed -i 's|wrong-label|flag|g' /opt/k8s-fix/svc-flag.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `flag` restores valid configuration (`app: flag`) without duplicating keys or corrupting the file.
