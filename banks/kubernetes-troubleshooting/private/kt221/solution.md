```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-fed.yaml
sed -i 's|wrong-label|fed|g' /opt/k8s-fix/svc-fed.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `fed` restores valid configuration (`app: fed`) without duplicating keys or corrupting the file.
