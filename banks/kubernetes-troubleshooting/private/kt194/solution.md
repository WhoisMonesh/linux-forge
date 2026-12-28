```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-auto.yaml
sed -i 's|wrong-label|auto|g' /opt/k8s-fix/svc-auto.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `auto` restores valid configuration (`app: auto`) without duplicating keys or corrupting the file.
