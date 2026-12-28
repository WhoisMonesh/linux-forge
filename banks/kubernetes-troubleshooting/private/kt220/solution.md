```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-exp.yaml
sed -i 's|wrong-label|exp|g' /opt/k8s-fix/svc-exp.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `exp` restores valid configuration (`app: exp`) without duplicating keys or corrupting the file.
