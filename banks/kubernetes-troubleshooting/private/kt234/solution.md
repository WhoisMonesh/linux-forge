```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-hook.yaml
sed -i 's|wrong-label|hook|g' /opt/k8s-fix/svc-hook.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `hook` restores valid configuration (`app: hook`) without duplicating keys or corrupting the file.
