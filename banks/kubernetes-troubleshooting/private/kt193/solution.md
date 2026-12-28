```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-auth.yaml
sed -i 's|wrong-label|auth|g' /opt/k8s-fix/svc-auth.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `auth` restores valid configuration (`app: auth`) without duplicating keys or corrupting the file.
