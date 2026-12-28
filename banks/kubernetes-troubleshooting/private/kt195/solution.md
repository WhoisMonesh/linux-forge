```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-bak.yaml
sed -i 's|wrong-label|bak|g' /opt/k8s-fix/svc-bak.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `bak` restores valid configuration (`app: bak`) without duplicating keys or corrupting the file.
