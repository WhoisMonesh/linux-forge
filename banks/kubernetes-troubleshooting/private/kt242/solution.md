```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-key.yaml
sed -i 's|wrong-label|key|g' /opt/k8s-fix/svc-key.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `key` restores valid configuration (`app: key`) without duplicating keys or corrupting the file.
