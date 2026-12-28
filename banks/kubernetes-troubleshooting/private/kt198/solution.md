```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-blob.yaml
sed -i 's|wrong-label|blob|g' /opt/k8s-fix/svc-blob.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `blob` restores valid configuration (`app: blob`) without duplicating keys or corrupting the file.
