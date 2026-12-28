```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-cert.yaml
sed -i 's|wrong-label|cert|g' /opt/k8s-fix/svc-cert.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `cert` restores valid configuration (`app: cert`) without duplicating keys or corrupting the file.
