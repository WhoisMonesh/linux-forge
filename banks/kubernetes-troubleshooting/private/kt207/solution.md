```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-ci.yaml
sed -i 's|wrong-label|ci|g' /opt/k8s-fix/svc-ci.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `ci` restores valid configuration (`app: ci`) without duplicating keys or corrupting the file.
