```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-ing.yaml
sed -i 's|wrong-label|ing|g' /opt/k8s-fix/svc-ing.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `ing` restores valid configuration (`app: ing`) without duplicating keys or corrupting the file.
