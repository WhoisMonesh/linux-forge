```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-gw.yaml
sed -i 's|wrong-label|gw|g' /opt/k8s-fix/svc-gw.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `gw` restores valid configuration (`app: gw`) without duplicating keys or corrupting the file.
